#!/usr/bin/env fish

set departments Developers "IT Operations" Auditors
set groups SG-Developers SG-IT-Operations SG-Auditors

# Load private environment configuration
set script_dir (dirname (status filename))
set config_file "$script_dir/config.local.fish"

if not test -f "$config_file"
    echo "ERROR: Missing configuration file: $config_file"
    exit 1
end

source "$config_file"
or exit 1

# Validate configuration
if not set -q tenant_id[1]; or not set -q domain[1]
    echo "ERROR: Missing tenant ID or domain."
    exit 1
end

if test -z "$tenant_id"; or test -z "$domain"
    echo "ERROR: Empty tenant ID or domain."
    exit 1
end

# Verify the active tenant
set current_tenant (az account show --query tenantId -o tsv)
or exit 1

if test "$current_tenant" != "$tenant_id"
    echo "ERROR: Incorrect Azure tenant."
    exit 1
end

# Explicit list of fictional lab users
set developers ethan.mitchell sofia.ramirez liam.chen \
    olivia.bennett noah.patel isabella.torres \
    lucas.morgan mia.sullivan

set operations james.carter amelia.brooks benjamin.lee \
    charlotte.davis henry.wilson evelyn.garcia \
    alexander.kim harper.lewis

set auditors daniel.foster abigail.scott matthew.reed \
    emily.rivera sebastian.clark elizabeth.hall \
    michael.wright victoria.adams

for i in (seq 1 (count $departments))

    set department $departments[$i]
    set group $groups[$i]

    echo "=== Processing $group ==="

    # Retrieve existing security group
    set group_id (az ad group list \
        --filter "displayName eq '$group'" \
        --query "[].id" -o tsv)

    or exit 1

    # Create group if it does not exist
    if test (count $group_id) -eq 0

        set group_id (az ad group create \
            --display-name "$group" \
            --mail-nickname "$group" \
            --query id -o tsv)

        or exit 1

        echo "Created: $group"

    else if test (count $group_id) -ne 1

        echo "ERROR: Multiple groups named $group"
        exit 1

    else
        echo "Group already exists"
    end

    # Select the corresponding lab users
    switch "$department"
        case Developers
            set users $developers
        case "IT Operations"
            set users $operations
        case Auditors
            set users $auditors
    end

    for username in $users

        set upn "$username@$domain"

        set user_id (az ad user show \
            --id "$upn" \
            --query id -o tsv)

        or exit 1

        # Check existing membership
        set is_member (az ad group member check \
            --group "$group_id" \
            --member-id "$user_id" \
            --query value -o tsv)

        or exit 1

        if test "$is_member" = true

            echo "SKIP: $upn already assigned"

        else if test "$is_member" = false

            az ad group member add \
                --group "$group_id" \
                --member-id "$user_id"

            or exit 1

            echo "ADDED: $upn"

        else
            echo "ERROR: Unexpected membership response"
            exit 1
        end
    end
end

echo "Identity configuration completed successfully."
