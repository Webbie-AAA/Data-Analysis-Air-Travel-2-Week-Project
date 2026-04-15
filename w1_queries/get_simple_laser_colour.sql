CREATE OR REPLACE FUNCTION get_simple_laser_colour(colour_string VARCHAR)
RETURNS VARCHAR
STABLE
LANGUAGE plpythonu
AS $$
    if 'green' in colour:
        return 'green'
    elif 'red' in colour:
        return 'red'
    elif 'blue' in colour:
        return 'blue'
    elif 'white' in colour:
        return 'white'
    elif 'yellow' in colour:
        return 'yellow'
    elif 'purple' in colour or 'violet' in colour or 'lavender' in colour:
        return 'purple'
    else:
        return 'unknown'
$$;