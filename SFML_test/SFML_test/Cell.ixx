export module Cell;

export class Cell
{
private:
    bool modifiable;
    int value;

public:
    // Default constructor
    constexpr Cell() noexcept : modifiable(false), value(0) {}

    // Getter for modifiable
    [[nodiscard]] inline bool is_modifiable() const noexcept { return modifiable; }

    // Setter for modifiable
    inline void set_modifiable(bool mod) noexcept { modifiable = mod; }

    // Assignment operator for int
    inline Cell& operator=(int val) noexcept
    {
        if (modifiable)
            value = val;
        return *this;
    }

    // Assignment operator for Cell
    inline Cell& operator=(const Cell& other) noexcept
    {
        if (modifiable)
            value = other.value;
        return *this;
    }

    // Getter for value
    [[nodiscard]] inline int get_value() const noexcept { return value; }
};
