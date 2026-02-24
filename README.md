# `Chip Widget Demo`

A simple Flutter app demonstrating the **Chip widget** and its four types (`FilterChip`, `ChoiceChip`, `InputChip`, `ActionChip`) in real-world scenarios like recipe filters, course levels, ingredient input, and actions.

## Screens

1. **FilterChip** – Select multiple dietary preferences (Vegan, Gluten-Free, etc.)
2. **ChoiceChip** – Select a single cooking level (Easy, Medium, Hard)
3. **InputChip** – Add or remove ingredients dynamically
4. **ActionChip** – Trigger an action, e.g., “Message Chef”

## Demo Instructions

1. Clone the repo:

   ```
   git clone https://github.com/shina227/chip_widget_presentation.git
   cd chip_widget_app
   ```

2. Get dependencies:

   ```
   flutter pub get
   ```

3. Run the app:

   ```
   flutter run
   ```

4. Interact with chips on each screen to see selection, addition, and action behaviors.

## Key Properties Demonstrated

- **label** → Displays text inside the chip
- **selected** → Shows whether a chip is active (used in FilterChip/ChoiceChip)
- **onSelected / onPressed** → Callback when chip is tapped
  Optional: `selectedColor`, `avatar` to enhance visual understanding

## Screenshots

![FilterChip Screen](FilterChip.png)
_FilterChip Screen_

![ChoiceChip Screen](ChoiceChip.png)
_ChoiceChip Screen_

![InputChip Screen](InputChip.png)
_InputChip Screen_

![ActionChip Screen](ActionChip.png)
_ActionChip Screen_
