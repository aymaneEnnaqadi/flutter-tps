# Chapitre 4 — Partie 1 : Boutons, Champs de texte

Study notes for the **Student Registration** form, explained with React Native equivalents.

- Code: [`lib/form/student_registration_form.dart`](../lib/form/student_registration_form.dart)
- Slides: `2.Flutter_ch4_4 et ch5.pdf`, pages 1–11

---

## 1. What we build

A screen with:

| Field | Widget |
|---|---|
| First Name / Last Name (side by side) | `TextFormField` inside `Row` + `Expanded` |
| Email / Phone (side by side) | `TextFormField` with `keyboardType` |
| City | `TextFormField` |
| Gender (Male / Female) | `RadioGroup` + `Radio` |
| Hobbies (Cricket, Football, Chess) | `CheckboxListTile` |
| Password | `TextFormField` with `obscureText: true` |
| Register / Reset | `ElevatedButton` / `OutlinedButton` |

---

## 2. Flutter ↔ React Native cheat sheet

| Flutter | React Native | Note |
|---|---|---|
| `StatefulWidget` + `State` class | function component + hooks | Flutter splits it into 2 classes |
| `build()` | the JSX `return (...)` | re-runs on every state change |
| `setState(() { ... })` | `setX(newValue)` | Flutter: mutate, then ask for a redraw |
| `TextEditingController` | `useRef` (or `useState`) | holds a field's text |
| `GlobalKey<FormState>` | `useForm()` from react-hook-form | `validate()`, `save()`, `reset()` |
| `validator:` | `rules:` in react-hook-form | return an error string, or `null` if valid |
| `dispose()` | `useEffect(() => () => cleanup, [])` | free resources on unmount |

---

## 3. StatefulWidget = component with state

**Flutter** uses 2 classes: the widget (the config) and its State (the data and `build`).

```dart
class StudentRegistrationForm extends StatefulWidget {
  const StudentRegistrationForm({super.key});

  @override
  State<StudentRegistrationForm> createState() =>
      _StudentRegistrationFormState();
}

class _StudentRegistrationFormState extends State<StudentRegistrationForm> {
  String _gender = 'Male';                    // state = a plain class field

  @override
  Widget build(BuildContext context) { ... }  // = your JSX return
}
```

**React Native** needs one function:

```jsx
function StudentRegistrationForm() {
  const [gender, setGender] = useState('Male');
  return ( /* JSX */ );
}
```

The `_` prefix (`_gender`, `_formKey`) means **private** in Dart. Only that file can use it.

---

## 4. setState: the biggest mental shift

**Flutter**: you **change the variable directly**, inside `setState`:

```dart
setState(() {
  _gender = value!;
  _selectedHobbies.add(hobby);   // mutating a list is fine here
});
```

**React**: you **never mutate**. You pass a new value:

```jsx
setGender(value);
setSelectedHobbies(prev => [...prev, hobby]);   // new array
```

> ⚠️ If you change a Flutter variable **without** `setState`, the data changes but the screen does **not** update. That's the same bug as mutating state in React.

---

## 5. TextEditingController = a ref for an input

Each text field gets a controller. You read `.text` whenever you need it.

```dart
final TextEditingController _firstNameController = TextEditingController();

TextFormField(controller: _firstNameController)

_firstNameController.text      // read the value
_firstNameController.clear()   // clear the field
```

React Native has 2 options:

```jsx
// A) controlled input (common in React)
const [firstName, setFirstName] = useState('');
<TextInput value={firstName} onChangeText={setFirstName} />

// B) ref (closest to a controller: no re-render on every keystroke)
const firstNameRef = useRef('');
<TextInput onChangeText={t => (firstNameRef.current = t)} />
```

A controller works like **option B**: typing does not re-render the whole form.

### dispose(): clean up the controllers

```dart
@override
void dispose() {
  _firstNameController.dispose();
  // ... one line per controller
  super.dispose();
}
```

This is the React equivalent of `useEffect(() => () => { cleanup }, [])`. In Flutter it is **required**, because controllers hold resources.

---

## 6. GlobalKey&lt;FormState&gt;: the key concept of the slides

> *"La commande `final _formKey = GlobalKey<FormState>();` est utilisée pour créer une clé unique (clé globale) qui permet de référencer et contrôler l'état d'un formulaire (Form)."*

### Rôle de GlobalKey&lt;FormState&gt; (4 roles)

| # | Role | Method | Returns / does |
|---|---|---|---|
| 1 | **Identifier** the form | `Form(key: _formKey)` | links the key to the form |
| 2 | **Valider** | `_formKey.currentState!.validate()` | `true` if every field is valid, `false` if there are errors |
| 3 | **Enregistrer** | `_formKey.currentState!.save()` | calls each field's `onSaved` |
| 4 | **Réinitialiser** | `_formKey.currentState!.reset()` | clears the fields |

### Validators

A validator is a function that receives the field's value:

- it returns a **String**, and that error text appears in red under the field
- it returns **`null`**, and the field is valid

```dart
String? _required(String? value) =>
    (value == null || value.trim().isEmpty) ? 'Champ obligatoire' : null;

String? _validateEmail(String? value) {
  if (_required(value) != null) return 'Champ obligatoire';
  return value!.contains('@') ? null : 'Email invalide';
}

String? _validatePassword(String? value) {
  if (_required(value) != null) return 'Champ obligatoire';
  return value!.length >= 6 ? null : '6 caractères minimum';
}
```

### Putting it together

```dart
Form(
  key: _formKey,
  child: Column(children: [
    TextFormField(controller: _emailController, validator: _validateEmail),
    ElevatedButton(onPressed: _register, child: const Text('Register')),
  ]),
)

void _register() {
  if (_formKey.currentState?.validate() ?? false) {   // runs ALL validators
    _formKey.currentState!.save();
    // form is valid → use the data
  }
}
```

`?.` and `??` work the same as in JavaScript: optional chaining, and a default if null.

### React Native equivalent (react-hook-form)

```jsx
const { control, handleSubmit, reset } = useForm();     // ≈ _formKey

<Controller
  control={control}
  name="email"
  rules={{                                               // ≈ validator
    required: 'Champ obligatoire',
    validate: v => v.includes('@') || 'Email invalide',
  }}
  render={({ field, fieldState }) => (
    <>
      <TextInput value={field.value} onChangeText={field.onChange} />
      {fieldState.error && <Text style={{ color: 'red' }}>{fieldState.error.message}</Text>}
    </>
  )}
/>

<Button title="Register" onPress={handleSubmit(onValid)} />   // ≈ validate()
<Button title="Reset" onPress={() => reset()} />              // ≈ reset()
```

Flutter draws the red error message for you. In React Native you render it yourself.

---

## 7. Layout: widgets = View + flexbox

| Flutter | React Native |
|---|---|
| `Column` | `<View>` (RN's default is already column) |
| `Row` | `<View style={{ flexDirection: 'row' }}>` |
| `Expanded` | `style={{ flex: 1 }}` |
| `SizedBox(height: 20)` | `<View style={{ height: 20 }} />` or `gap: 20` |
| `SingleChildScrollView` | `<ScrollView>` |
| `Padding` / `EdgeInsets.all(16)` | `style={{ padding: 16 }}` |
| `Center` | `style={{ alignItems: 'center' }}` |
| `CrossAxisAlignment.start` | `alignItems: 'flex-start'` |

Two fields side by side:

```dart
Row(children: [
  Expanded(child: TextFormField(...)),
  const SizedBox(width: 20),
  Expanded(child: TextFormField(...)),
])
```

```jsx
<View style={{ flexDirection: 'row', gap: 20 }}>
  <TextInput style={{ flex: 1 }} />
  <TextInput style={{ flex: 1 }} />
</View>
```

---

## 8. Text field props

| Flutter | React Native |
|---|---|
| `obscureText: true` | `secureTextEntry` |
| `keyboardType: TextInputType.emailAddress` | `keyboardType="email-address"` |
| `keyboardType: TextInputType.phone` | `keyboardType="phone-pad"` |
| `InputDecoration(hintText: '...')` | `placeholder="..."` |
| `InputDecoration(labelText: '...')` | a `<Text>` label you place yourself |
| `border: OutlineInputBorder()` | `style={{ borderWidth: 1, borderRadius: 4 }}` |

```dart
TextFormField(
  controller: _passwordController,
  validator: _validatePassword,
  obscureText: true,
  decoration: const InputDecoration(
    labelText: 'Password',
    hintText: 'Enter your password',
    border: OutlineInputBorder(),
  ),
)
```

---

## 9. Radio buttons (Gender)

### RadioListTile (from the slides)

- Combines a radio button and a `ListTile`
- Shows a radio button next to a title, plus an optional subtitle
- `value`: the value of this option
- `groupValue`: the value currently selected. All options in a group share it.
- `onChanged`: the callback when a radio is selected

> ⚠️ **Depuis Flutter 3.35**, `groupValue` and `onChanged` on `Radio` / `RadioListTile` are **deprecated**.
> → Use the **`RadioGroup`** widget instead. The old way still works but is not recommended.

### The new way (used in our code)

`RadioGroup` holds the selected value. Each `Radio` only declares its own `value`.

```dart
RadioGroup<String>(
  groupValue: _gender,
  onChanged: (value) {
    setState(() {
      _gender = value!;
    });
  },
  child: const Row(children: [
    Expanded(child: ListTile(title: Text('Male'),   leading: Radio<String>(value: 'Male'))),
    Expanded(child: ListTile(title: Text('Female'), leading: Radio<String>(value: 'Female'))),
  ]),
)
```

### React Native equivalent

RN has no built-in radio, so you build one:

```jsx
{['Male', 'Female'].map(g => (
  <Pressable key={g} onPress={() => setGender(g)} style={{ flexDirection: 'row' }}>
    <Text>{gender === g ? '◉' : '○'}</Text>
    <Text>{g}</Text>
  </Pressable>
))}
```

`RadioGroup` works like a parent component that owns the state and gives it to its children, similar to a Context provider for the radios.

---

## 10. Checkboxes (Hobbies)

```dart
final List<String> _hobbies = ['Cricket', 'Football', 'Chess'];
final List<String> _selectedHobbies = [];

Column(
  children: _hobbies.map((hobby) {
    return CheckboxListTile(
      title: Text(hobby),
      value: _selectedHobbies.contains(hobby),   // checked?
      onChanged: (value) {
        setState(() {
          if (value == true) {
            _selectedHobbies.add(hobby);
          } else {
            _selectedHobbies.remove(hobby);
          }
        });
      },
    );
  }).toList(),
)
```

The slides also show a longer version with 3 separate `CheckboxListTile`s (`_hobbies[0]`, `_hobbies[1]`, `_hobbies[2]`). It does the same thing. The `.map` version is shorter.

### React Native equivalent

```jsx
{hobbies.map(hobby => {
  const checked = selectedHobbies.includes(hobby);
  return (
    <Pressable
      key={hobby}
      onPress={() =>
        setSelectedHobbies(prev =>
          checked ? prev.filter(h => h !== hobby) : [...prev, hobby])
      }>
      <Text>{checked ? '☑' : '☐'} {hobby}</Text>
    </Pressable>
  );
})}
```

Dart's `.map` returns a lazy `Iterable`, so you need `.toList()` to get a list of widgets.

---

## 11. Buttons and feedback

| Flutter | React Native |
|---|---|
| `ElevatedButton(onPressed: _register, child: Text('Register'))` | `<Button title="Register" onPress={register} />` |
| `OutlinedButton(...)` | `<Pressable>` with a border style |
| `ScaffoldMessenger.of(context).showSnackBar(SnackBar(...))` | `ToastAndroid.show(...)` / `Alert.alert(...)` |

In Flutter the label is a **child widget** (`child: Text(...)`), not a string prop. Everything is a widget.

### Reset: clear everything

```dart
void _reset() {
  _formKey.currentState!.reset();   // reset the Form fields
  _firstNameController.clear();     // clear each controller
  // ...
  setState(() {
    _gender = 'Male';               // non-text state must be reset by hand
    _selectedHobbies.clear();
  });
}
```

---

## 12. To remember for the exam ✅

1. **`GlobalKey<FormState>`** is a unique key used to reference and control the `Form`.
2. **`validate()`** returns `true` if every field is valid, and `false` if there are errors.
3. **`save()`** saves the data. **`reset()`** clears the form.
4. **Validator**: returning `null` means valid. Returning a `String` shows that error message.
5. **`TextEditingController`** reads (`.text`) or clears (`.clear()`) a field. Dispose of it in `dispose()`.
6. **`setState`** is required, or the screen does not redraw.
7. **Since Flutter 3.35**, use **`RadioGroup`** instead of `groupValue`/`onChanged` on `Radio`.
8. **`obscureText: true`** hides the password.

---

## 13. Try it yourself

1. Run the app and open the form tab.
2. Click **Register** with empty fields. Red errors appear (validators returned a String).
3. Type an email without `@`. You see "Email invalide".
4. In the code, delete the `setState(() {` wrapper around the hobby checkbox, then hot reload. The box no longer ticks when clicked. Put it back.
