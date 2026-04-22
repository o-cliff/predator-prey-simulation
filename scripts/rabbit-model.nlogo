breed [ rabbits rabbit ]


to setup
    clear-all
    ask patches [ set pcolor green ]
    let new_rabbits 0

    create-rabbits initial-number-rabbits
    [
        set shape "triangle"
        set color white
        set size 1.5
        set label-color blue - 2
        setxy random-xcor random-ycor
    ]

    reset-ticks
end


to go
    if not any? turtles [ stop ]
    ask rabbits [
        move
        reproduce-rabbits
        death-rabbits
    ]

    tick
end


to move
    rt random 50
    lt random 50
    fd 1
end


to reproduce-rabbits
    if random-float 100 < (rabbits-reproduce) * (1 - count rabbits / max-rabbits) [
        hatch 1 [ rt random-float 360 fd 1 ]
    ]
end


to death-rabbits
    if random-float 100 < abs (rabbits-deathrate * (1 - count rabbits / max-rabbits)) [ die ]
end
