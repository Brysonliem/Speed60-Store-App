<div id="default-carousel" class="relative w-full" data-carousel="slide">
  <div class="mx-4 md:mx-16 mt-6">
    <div class="relative overflow-hidden rounded-3xl shadow-lg bg-black/5 ring-1 ring-black/10">

      <!-- Banner height (besar tapi tidak kebablasan) -->
      <div class="relative h-[380px] md:h-[460px] lg:h-[520px]">
        @foreach ($images as $i => $image)
          <div class="{{ $i === 0 ? '' : 'hidden' }} duration-500 ease-in-out" data-carousel-item {{ $i === 0 ? 'data-carousel-item="active"' : '' }}>
            <!-- background blur + overlay di bawah tombol -->
            <div class="pointer-events-none absolute inset-0 -z-10 overflow-hidden">
              <img
                src="{{ $image }}"
                alt="Background {{ $i+1 }}"
                class="h-full w-full object-cover blur-lg scale-110 opacity-70"
                loading="lazy" decoding="async"
              />
              <div class="absolute inset-0 bg-black/60"></div>
            </div>

            <!-- gambar utama; fokus sedikit ke tengah-atas agar tidak terpotong ekstrem -->
            <img
              src="{{ $image }}"
              alt="Slide {{ $i+1 }}"
              class="block h-full w-full object-cover object-[50%_45%]"
              loading="lazy" decoding="async"
              sizes="(max-width: 768px) 100vw, 1200px"
              srcset="{{ $image }} 480w, {{ $image }} 768w, {{ $image }} 1024w, {{ $image }} 1280w"
            />
          </div>
        @endforeach
      </div>

      <!-- Controls -->
      <button type="button"
        class="absolute left-0 top-0 z-30 flex h-full items-center justify-center px-2 sm:px-3 md:px-4 focus:outline-none"
        data-carousel-prev>
        <span class="inline-flex items-center justify-center rounded-full bg-white/30 p-2 backdrop-blur-md transition hover:bg-white/50 focus:ring-4 focus:ring-white">
          <svg class="h-4 w-4 text-white rtl:rotate-180" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 6 10">
            <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 1 1 5l4 4"/>
          </svg>
          <span class="sr-only">Previous</span>
        </span>
      </button>
      <button type="button"
        class="absolute right-0 top-0 z-30 flex h-full items-center justify-center px-2 sm:px-3 md:px-4 focus:outline-none"
        data-carousel-next>
        <span class="inline-flex items-center justify-center rounded-full bg-white/30 p-2 backdrop-blur-md transition hover:bg-white/50 focus:ring-4 focus:ring-white">
          <svg class="h-4 w-4 text-white rtl:rotate-180" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 6 10">
            <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="m1 9 4-4-4-4"/>
          </svg>
          <span class="sr-only">Next</span>
        </span>
      </button>
    </div>
  </div>
</div>
