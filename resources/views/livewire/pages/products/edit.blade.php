<form wire:submit.prevent="update" class="mt-4">
    @csrf

    {{-- ========== SECTION ATAS ========== --}}
    <div class="bg-white/60 border rounded-lg p-4 mb-6">
        <h3 class="text-base font-semibold text-gray-800 mb-4">Informasi Utama</h3>

        <div class="grid grid-cols-6 gap-4">
            {{-- Upload Picture Product + Preview --}}
            <div class="col-span-6 md:col-span-2">
                <label for="multiple_files" class="block mb-2 text-sm font-medium text-gray-900">Upload Picture Product</label>
                <input
                    wire:model="newImages"
                    id="multiple_files"
                    type="file"
                    multiple
                    class="block w-full text-sm text-gray-900 border border-gray-300 rounded-lg cursor-pointer bg-gray-50 focus:outline-none">
                @error('newImages.*')
                <span class="text-red-500 text-sm">{{ $message }}</span>
                @enderror

                {{-- Loading upload baru --}}
                <div
                    wire:loading.delay
                    wire:target="newImages"
                    class="mt-3 flex items-center justify-center w-32 h-32 border border-gray-200 rounded-lg bg-gray-50">
                    <div class="px-3 py-1 text-xs font-medium text-blue-800 bg-blue-200 rounded-full animate-pulse">
                        UPLOADING...
                    </div>
                </div>

                {{-- Preview: gambar baru --}}
                @if (!empty($previewNewImages))
                <div class="flex flex-wrap mt-3 gap-3">
                    @foreach ($previewNewImages as $index => $image)
                    <div class="relative w-24 h-24">
                        <img src="{{ $image }}" alt="Preview" class="object-cover w-full h-full rounded-lg" />
                        <button
                            type="button"
                            wire:click="removeImage({{ $index }})"
                            class="absolute top-0 right-0 bg-red-600 text-white rounded-full w-5 h-5 text-xs flex items-center justify-center"
                            title="Hapus">&times;</button>
                    </div>
                    @endforeach
                </div>
                @endif

                {{-- Preview: gambar existing --}}
                @if (!empty($existingImages))
                <div class="flex flex-wrap mt-3 gap-3">
                    @foreach ($existingImages as $image)
                    <div class="relative w-24 h-24">
                        <img
                            src="{{ asset('storage/' . $image['image_path']) }}"
                            alt="Existing Image"
                            class="object-cover w-full h-full rounded-lg" />
                        <button
                            type="button"
                            wire:click="removeExistingImage({{ $image['id'] }})"
                            class="absolute top-0 right-0 bg-red-600 text-white rounded-full w-5 h-5 text-xs flex items-center justify-center"
                            title="Hapus">&times;</button>
                    </div>
                    @endforeach
                </div>
                @endif
            </div>

            {{-- Product Name --}}
            <div class="col-span-6 md:col-span-4">
                <label for="name" class="block mb-2 text-sm font-medium text-gray-900">Product Name</label>
                <input
                    wire:model="form.name"
                    id="name"
                    type="text"
                    class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5"
                    required />
                @error('form.name')
                <span class="text-red-500 text-sm">{{ $message }}</span>
                @enderror
            </div>

            {{-- Variants (full width) --}}
            <div class="col-span-6">
                <div class="mt-2">
                    <h3 class="text-lg font-medium text-gray-700">Variants</h3>
                    <p class="text-sm text-gray-500 mb-2">Add one or more variants below.</p>
                </div>

                @foreach ($variantForms as $i => $variant)
                <div class="border border-gray-200 rounded-lg p-4 mb-4 bg-gray-50">
                    <div class="flex justify-between items-center mb-2">
                        <h4 class="font-semibold text-gray-800">Variant #{{ $i + 1 }}</h4>
                        <button
                            type="button"
                            wire:click.prevent="removeVariant({{ $i }})"
                            class="text-red-600 hover:underline text-sm">
                            Remove
                        </button>
                    </div>

                    <div class="grid grid-cols-6 gap-4">
                        {{-- Color --}}
                        <div class="col-span-6 sm:col-span-3 md:col-span-2">
                            <label class="block mb-2 text-sm font-medium text-gray-900">Color</label>
                            <input
                                wire:model="variantForms.{{ $i }}.color"
                                type="text"
                                class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5"
                                placeholder="E.g. Red"
                                required />
                            @error("variantForms.$i.color")
                            <span class="text-red-500 text-sm">{{ $message }}</span>
                            @enderror
                        </div>

                        {{-- Color Code --}}
                        <div class="col-span-6 sm:col-span-3 md:col-span-2">
                            <label class="block mb-2 text-sm font-medium text-gray-900">Color Code</label>
                            <input
                                wire:model="variantForms.{{ $i }}.color_code"
                                type="color"
                                class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5"
                                required />
                            @error("variantForms.$i.color_code")
                            <span class="text-red-500 text-sm">{{ $message }}</span>
                            @enderror
                        </div>

                        {{-- Stock --}}
                        <div class="col-span-3 sm:col-span-2 md:col-span-1">
                            <label class="block mb-2 text-sm font-medium text-gray-900">Stock</label>
                            <input
                                wire:model="variantForms.{{ $i }}.current_stock"
                                type="number" min="0"
                                class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5"
                                required />
                            @error("variantForms.$i.current_stock")
                            <span class="text-red-500 text-sm">{{ $message }}</span>
                            @enderror
                        </div>

                        {{-- Price --}}
                        <div class="col-span-3 sm:col-span-2 md:col-span-1">
                            <label class="block mb-2 text-sm font-medium text-gray-900">Price</label>
                            <input
                                wire:model="variantForms.{{ $i }}.price"
                                type="number" step="0.01"
                                class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5"
                                required />
                            @error("variantForms.$i.price")
                            <span class="text-red-500 text-sm">{{ $message }}</span>
                            @enderror
                        </div>

                        {{-- Purchase Unit --}}
                        <div class="col-span-3 sm:col-span-2 md:col-span-1">
                            <label class="block mb-2 text-sm font-medium text-gray-900">Purchase Unit</label>
                            <select
                                wire:model="variantForms.{{ $i }}.purchase_unit"
                                class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5"
                                required>
                                <option value="" disabled selected>-- Select Unit --</option>
                                <option value="set">set</option>
                                <option value="pcs">pcs</option>
                            </select>
                            @error("variantForms.$i.purchase_unit")
                            <span class="text-red-500 text-sm">{{ $message }}</span>
                            @enderror
                        </div>

                        {{-- Unit Per Set (optional) --}}
                        <div class="col-span-3 sm:col-span-2 md:col-span-1">
                            <label class="block mb-2 text-sm font-medium text-gray-900">Unit Per Set (if any)</label>
                            <input
                                wire:model="variantForms.{{ $i }}.unit_per_set"
                                type="number" step="0.01"
                                class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5"
                                placeholder="e.g. 10" />
                            @error("variantForms.$i.unit_per_set")
                            <span class="text-red-500 text-sm">{{ $message }}</span>
                            @enderror
                        </div>
                    </div>
                </div>
                @endforeach

                <button
                    type="button"
                    wire:click.prevent="addVariant"
                    class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
                    + Add Another Variant
                </button>
            </div>

            {{-- Material (paling bawah section atas) --}}
            <div class="col-span-6 md:col-span-3">
                <label for="material" class="block mb-2 text-sm font-medium text-gray-900">Material</label>
                <select
                    wire:model="form.material"
                    id="material"
                    class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5">
                    <option disabled value="">-- PILIH MATERIAL --</option>
                    <option value="STAINLESS">STAINLESS</option>
                    <option value="TITANIUM">TITANIUM</option>
                </select>
                @error('form.material')
                <span class="text-red-500 text-sm">{{ $message }}</span>
                @enderror
            </div>
        </div>
    </div>

    {{-- ========== SECTION BAWAH ========== --}}
    <div class="bg-white/60 border rounded-lg p-4 mb-6">
        <h3 class="text-base font-semibold text-gray-800 mb-4">Klasifikasi Produk</h3>

        <div class="grid grid-cols-6 gap-4">
            {{-- Tipe Produk --}}
            <div class="col-span-6 md:col-span-2">
                <label for="product_type_id" class="block mb-2 text-sm font-medium text-gray-900">Pilih Tipe Produk</label>
                <select
                    wire:model="form.product_type_id"
                    id="product_type_id"
                    class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5">
                    <option value="" disabled selected>-- Pilih Tipe Produk --</option>
                    @foreach ($product_types as $type)
                    <option value="{{ $type->id }}">{{ $type->name }}</option>
                    @endforeach
                </select>
                @error('form.product_type_id')
                <span class="text-red-500 text-sm">{{ $message }}</span>
                @enderror
            </div>

            {{-- Sub Tipe Produk --}}
            <div class="col-span-6 md:col-span-2">
                <label for="sub_product_type_id" class="block mb-2 text-sm font-medium text-gray-900">Pilih Sub Tipe Produk</label>
                <select
                    wire:model="form.sub_product_type_id"
                    id="sub_product_type_id"
                    class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5">
                    <option value="" selected>-- Pilih Sub Tipe Produk --</option>
                    @foreach ($sub_product_types as $sub_type)
                    <option value="{{ $sub_type->id }}">{{ $sub_type->name }}</option>
                    @endforeach
                </select>
                {{-- fix field error yang benar --}}
                @error('form.sub_product_type_id')
                <span class="text-red-500 text-sm">{{ $message }}</span>
                @enderror
            </div>

            {{-- Tipe Motor (dropdown checkbox) --}}
            <div class="col-span-6 md:col-span-2">
                <label class="block mb-2 text-sm font-medium text-gray-900">Pilih Tipe Motor</label>

                <button
                    id="dropdownCheckboxButton"
                    data-dropdown-toggle="dropdownDefaultCheckbox"
                    type="button"
                    class="text-white bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 inline-flex items-center justify-between w-full">
                    Tipe Motor
                    <svg class="w-2.5 h-2.5 ms-3" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 10 6">
                        <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="m1 1 4 4 4-4" />
                    </svg>
                </button>

                <div id="dropdownDefaultCheckbox"
                    class="z-10 hidden w-full bg-white divide-y divide-gray-100 rounded-lg shadow-sm max-h-60 overflow-y-auto mt-2">
                    <ul class="p-3 space-y-3 text-sm text-gray-700" aria-labelledby="dropdownCheckboxButton">
                        @foreach($motorCategories as $motor)
                        <li>
                            <label for="motor-{{ $motor->id }}" class="flex items-center gap-2 cursor-pointer">
                                <input
                                    type="checkbox"
                                    wire:model="selectedMotorCategoryIds"
                                    value="{{ $motor->id }}"
                                    id="motor-{{ $motor->id }}"
                                    class="w-4 h-4 text-blue-600 bg-gray-100 border-gray-300 rounded-sm focus:ring-blue-500 focus:ring-2">
                                <span class="text-sm font-medium text-gray-900">{{ $motor->name }}</span>
                            </label>
                        </li>
                        @endforeach
                    </ul>
                </div>
            </div>
        </div>
    </div>

    {{-- (Opsional) Deskripsi --}}
    <div class="bg-white/60 border rounded-lg p-4 mb-6">
        <h3 class="text-base font-semibold text-gray-800 mb-3">Product Description</h3>

        <div
            wire:ignore
            x-data
            x-init="
        const quill = new Quill($refs.quillEditor, { theme: 'snow' });
        quill.root.innerHTML = @this.get('form.description') || '';
        quill.on('text-change', function () { @this.set('form.description', quill.root.innerHTML); });
        $watch('form.description', value => { if (quill.root.innerHTML !== value) { quill.root.innerHTML = value; } });
      ">
            <div x-ref="quillEditor" style="height: 200px;"></div>
        </div>
        @error('form.description') <span class="text-red-500 text-sm">{{ $message }}</span> @enderror
    </div>

    {{-- Submit --}}
    <div class="flex">
        <div class="ms-auto">
            <button
                type="submit"
                wire:loading.attr="disabled"
                wire:target="update"
                class="text-white bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 inline-flex items-center">
                <svg
                    wire:loading wire:target="update"
                    aria-hidden="true" role="status"
                    class="inline w-4 h-4 me-3 text-white animate-spin"
                    viewBox="0 0 100 101" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M100 50.5908C100 78.2051 77.6142 100.591 C50 100.591C22.3858 100.591 0 78.2051 0 50.5908 C0 22.9766 22.3858 0.59082 50 0.59082 C77.6142 0.59082 100 22.9766 100 50.5908 Z" fill="#E5E7EB" />
                    <path d="M93.9676 39.0409C96.393 38.4038 97.8624 35.9116 97.0079 33.5539C95.2932 28.8227 92.871 24.3692 89.8167 20.348C85.8452 15.1192 80.8826 10.7238 75.2124 7.41289 C69.5422 4.10194 63.2754 1.94025 56.7698 1.05124C51.7666 0.367541 46.6976 0.446843 41.7345 1.27873C39.2613 1.69328 37.813 4.19778 38.4501 6.62326C39.0873 9.04874 41.5694 10.4717 44.0505 10.1071C47.8511 9.54855 51.7191 9.52689 55.5402 10.0491 C60.8642 10.7766 65.9928 12.5457 70.6331 15.2552C75.2735 17.9648 79.3347 21.5619 82.5849 25.841C84.9175 28.9121 86.7997 32.2913 88.1811 35.8758C89.083 38.2158 91.5421 39.6781 93.9676 39.0409Z" fill="currentColor" />
                </svg>
                <span wire:loading.remove wire:target="update">Perbarui</span>
                <span wire:loading wire:target="update">Memperbarui...</span>
            </button>
        </div>
    </div>
</form>