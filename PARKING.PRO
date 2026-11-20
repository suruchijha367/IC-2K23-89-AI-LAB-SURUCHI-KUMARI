DOMAINS
    vehicle = symbol
    space = symbol
    kind = symbol
    status = symbol

PREDICATES
    parking_space(space, kind, status, integer)
    vehicle_need(vehicle, kind)
    already_assigned(space)
    suitable(vehicle, space)
    allocate(vehicle, space)
    show_car
    show_bike
    show_ambulance
    show_unavailable

CLAUSES
    % Ten parking spaces: name, type, status, distance
    parking_space(p1, compact, occupied, 5).
    parking_space(p2, compact, available, 3).
    parking_space(p3, regular, available, 4).
    parking_space(p4, reserved, available, 2).
    parking_space(p5, large, available, 6).
    parking_space(p6, accessible, available, 1).
    parking_space(p7, regular, occupied, 7).
    parking_space(p8, compact, available, 8).
    parking_space(p9, large, available, 9).
    parking_space(p10, regular, available, 10).

    % Example vehicles and their parking requirements
    vehicle_need(car1, regular).
    vehicle_need(bike1, compact).
    vehicle_need(ambulance1, accessible).
    vehicle_need(truck1, large).

    % P1 and P7 are occupied; they cannot be allocated.
    % P4 is reserved and is not used for ordinary vehicles.
    already_assigned(p1).
    already_assigned(p7).

    suitable(V, S) :-
        vehicle_need(V, Required),
        parking_space(S, Required, available, Distance),
        not(already_assigned(S)).

    allocate(V, S) :-
        suitable(V, S).

    show_car :-
        write("SMART PARKING SYSTEM"), nl,
        write("Vehicle: Car"), nl,
        allocate(car1, S),
        write("Allocated Space: "), write(S), nl,
        write("Space Type: Regular"), nl,
        write("Status: Successfully Allocated"), nl,
        write("Reason: The space is available and matches the requirement."), nl.

    show_bike :-
        write("SMART PARKING SYSTEM"), nl,
        write("Vehicle: Bike"), nl,
        allocate(bike1, S),
        write("Allocated Space: "), write(S), nl,
        write("Space Type: Compact"), nl,
        write("Status: Successfully Allocated"), nl.

    show_ambulance :-
        write("SMART PARKING SYSTEM"), nl,
        write("Vehicle: Ambulance"), nl,
        allocate(ambulance1, S),
        write("Allocated Space: "), write(S), nl,
        write("Priority: Accessibility requirement"), nl,
        write("Status: Successfully Allocated"), nl.

    show_unavailable :-
        write("No suitable available space for this vehicle."), nl.

GOAL
    write("SMART PARKING SPACE ALLOCATION"), nl,
    write("Test 1 - Car requiring regular parking:"), nl,
    show_car,
    nl,
    write("Test 2 - Bike requiring compact parking:"), nl,
    show_bike,
    nl,
    write("Test 3 - Ambulance requiring accessible parking:"), nl,
    show_ambulance,
    nl,
    write("Occupied spaces P1 and P7 are excluded from allocation."), nl.
