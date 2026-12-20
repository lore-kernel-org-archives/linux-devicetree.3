Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791084;
	b=XJgZjPTAqcNQrg04cNBrPImxxlXVa3KunlxBoESHkYVxKjojfeTaiNEdIglftb4BD362
	 0GUx4pHkvcyxDHxG4imO69UPWEAMtkjDDsvXvrp0nJThKksPlg99oskYox6S4S/FDMpqv
	 sLXOuF4RtEKHVzElfeAb7PZV0QJp1+9HcWl+nmrqPpYvLVbTlKob4j075a/VHbV49ZCwm
	 h8ggoshIc7ztKctJnq+orRsUmZVPQAaxbP9dh7y4uza2B04KXInziX+fYXkCcVma2xJCK
	 ncYSurynSYJkUa8yQcpmuAX6lWa0NMLIjHUsp3A+qHBaf+tu0XTliqnjEtxqQCpFX/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vVF4V6MzgnoOf1+NoLDz8SWdiby3ZwKmNymB2/lQwgc=;
	b=I8SWtlQCFoLVAEofc3SrUK4SIbxZTf6KGszklPoxIMFJ7KF4lRjhi8VpGYUgF7POGyY1
	 nSS9pCF+CKc8wBMPDEdjTfniS8sSJRGaf1AzMZ0A4RJxFwgVJiXotCCia+dqD9fILQrPT
	 zodVw22gvolSc2/+dXjIIPH6V0XSRRlz+gZNVO5APDFeRxN+e2OaJm3d1NJrqD9Ijwmzm
	 AA3vEvFxtMp3KcoWeA1MsyGCpQW4+HzIo6BQYpVTGL+wOSa4dc84GfkjS/zBA6YDthtyb
	 eMw2mE8g68QTV/Q9cs/itcPPsK1ja0GK0Cd9ZLpWAhYf6mCIX01Oltxa0qqvEfHahnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nYmT+RNA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F36606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nYmT+RNA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso695198f8f.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797791081; x=1798395881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVF4V6MzgnoOf1+NoLDz8SWdiby3ZwKmNymB2/lQwgc=;
        b=nYmT+RNAt+NXK8Y/Rzccf3/J5YjLZX1wpoG42t+xT+0wGsN08mAhtxKCBrsx3K5hQA
         fqFcgu2H35D3QR1afPzavxev+OEMk3o+HZDIt/71u7ZtPYymmL9/kblyZhehdMNV4uW+
         GAJNaJZTCIZLmdNFsS73Z5IW/uSH2Cr9Y7XXhd1LvAaQJ4S86LUGM4a3c17Q8Bf+t1UI
         Ldv3asYyfY2SDGfHjzgDKRDbI5GkQL/z9WUqG5PXdbbPoyqlJgxCF823H1VxjXOaqDHL
         1sJp4h5TDAljZtIv7HB/8lBhEWdzbwYGhIk+QNhD2MzaevxnSpJnuVi7oBtUN666foWT
         G4qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791081; x=1798395881;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVF4V6MzgnoOf1+NoLDz8SWdiby3ZwKmNymB2/lQwgc=;
        b=DTHKJgVho5tGzL0HSnQuGkXBG4/ZT7LCHrL45OoukeO4RmlKKyBvNh7yQ2e/csbB2B
         TK5RrCt5CSYXaA9P0OEjQZoOv7EXM4hD4oJfbmHMxEFcWpAkX0aPllSLWfsP7v9J8qPn
         mymnlboVj1wT0Pj1ibJzoT1ZG8idE5DW0yO4hY34ogJjDTIzy+fzjsvLMdzN9nj7od2L
         zM7KANjyM6QNEL6YQasayZUoUQQ1cG/8ulNCN2My/uAcBr0oup7yDE2wFcf2wS77PEEH
         mKLTPh5Q2LYyqgcJx2u2HLyiLJyvkvsiuuVjcH+A3AsVye4gevk3fSQpPyYwWaex4qQs
         hzNw==
X-Forwarded-Encrypted: i=1; AL+hErHTUKQ2afkz+3iEjA5p2yuWqJXlGC5+ePTwChZ0e8siT0ma30aIRvBPfkVVRkLTfPWyQK2Vl4O8mcuJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGPSQ1QyQC1b/SfscgHDSjamT+tldzkNB53CCCDHxI5WA3kU6/a
	9T4nbIvgYskTlal8fU9lkjvSGed8JgDmIXGQKQpaArDJ23nbkrASR74faqiqDoUKciw=
X-Gm-Gg: AZFdTZfSdpcv6zCq95IUVehQTPTuLi2a24ngvOcOTXyx2xZRnf9MAMOs7DweFlDwzwE
	NNGcGrY6fq9bnH3ENCNJU4BDBY7/FCxlikMXRJDIz4vAlDmlt+Kc1ShvgnQ+p2Ld64tHgIVny2b
	qlYJp85qgNnqLoU1ax9Ch0cLEVanfaTmpNSatZaWsCNelbyplx5+kT1E3f3y3euYJVjdYcReben
	GvXJQmPsjGZ4NB5dyVHT9NbfiWSHhA8KAcx+fhf+oT/sI2g/g+qZFPD5NQrGk45AXoFwBlGVi/L
	zAfwHuKmLGaDnKz/EhkwMtofGAp28yzfp9Pw6au+qgdkKlt3xYhPH7qzd7Lma4uvMQ42+DqGlDK
	7cATzVx1kKr5A6ZZlzgggCOKy2Bkn96VyKsQCXaf9oGFn2Z76fEyzJX62kcLiPJmXO2GwetbTc8
	ss5QkWtBFGsFgDvQuKvqZgaC8qsd5QmIHB3BOy3Ja2w1HsI2W4EtZWjPehXyMp2qZvzSDfSC4Ay
	4jBFMbmVsj8M1/2Dqcj3P1QEZrXOSmYJ6VpmGx4dx0rpyW7UxP4pZg4h5401BPOudJrqHArgK2o
	yY6tdzvQRycoG3sH6FEXPPBl5BdukBIO+MBAnWVOUht6BdYyN660aTikjwHNYXot1bftIdQ=
X-Received: by 2002:a05:6000:144c:b0:4ef:29b6:4e3a with SMTP id ffacd0b85a97d-4ef29b64ee6mr7089992f8f.20.1797791081137;
        Sun, 20 Dec 2026 10:24:41 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f461f8sm13087778f8f.13.2026.12.20.10.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:24:40 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lucas Tanure <tanure@linux.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-mmc@vger.kernel.org
Subject: Re: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
Date: Sun, 20 Dec 2026 19:24:39 +0100
Message-ID: <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue 15 Dec 2026 at 22:40, Lucas Tanure <tanure@linux.com> wrote:

> The meson-gx driver turns HS400 off on every Amlogic SoC, so eMMC
> cards stay at HS200. This series enables HS400 on the T7, following
> the T7 vendor driver, and enables it on the Khadas VIM4, whose eMMC
> (Samsung, eMMC 5.1) has its data strobe wired to the SoC.
>
>  - Patch 1 describes the eMMC reset line of the VIM4. It does not
>    depend on the rest.
>  - Patch 2 sets up the data strobe and tunes the strobe shift after
>    the switch to HS400: it reads EXT_CSD at each of the 64 shifts and
>    takes the middle of the longest working range, as mtk-sd does.
>    The good range depends on the board.
>  - Patch 3 tunes the CMD input delay, which a 200 MHz bus needs.
>  - Patch 4 runs the first clock input at 800 MHz in HS400 only, so
>    the bus reaches 200 MHz instead of 166 MHz. Other modes keep the
>    crystal, as their tuning needs a divider above one.
>  - Patch 5 enables HS400 on the VIM4. Without patch 2 the driver
>    still clears the HS400 capability, so this patch is safe to apply
>    on its own.
>
> Enhanced strobe is not used; the vendor driver does not use it either.
>
> Tested on the Khadas VIM4: sequential reads go from 146 MB/s (HS200)
> to 172 MB/s (HS400 at 166 MHz) and 184 MB/s (HS400 at 200 MHz), with
> no I/O errors, also after warm reboots. Only this board was tested;
> tests on other T7 boards are welcome.
>
> linux-next does not boot on the T7 as is: since 5b07c36129e7
> ("firmware: arm: scmi: Add centralized detection of truncated
> replies") every SCMI clock fails, and the SD and eMMC hosts then fail
> to probe. The tests above ran with that check reduced to a warning.
> This is unrelated to the series; reported here:
> https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5=
h=3DSw7zPdKdQ@mail.gmail.com/
>
> Patches 2, 3 and 4 are for the mmc tree, 1 and 5 for the Amlogic tree.

Hi Lucas,

I have measured the timings of this controller on G12B and GXL for a
while, and I am worried about the clock timing that this series uses in
HS400.

The phase fields do not behave as the documentation says. core_phase and
tx_phase are documented as quarters of the core clock period. In my
measurements, they only behave that way when the divider is a multiple
of 4. At other dividers they land somewhere less obvious, and at divider
1 they have no effect at all.

My guess is the HW counts the cycles of the input clock compared to the
post divider clock somehow.

In HS400, this series sets core phase 0 and tx phase 0. At divider 2
(patch 4, 800 MHz / 2) and at divider 3 (patch 2, 1 GHz / 3), these two
phases land on the same tick, so the controller launches the data on the
clock edge. Only the fixed tx_delay of 16 steps, about 0.8 ns, moves the
clock away from the data. On G12B at 200 MHz, real data writes fail when
the clock is delayed by less than about 500 ps, which readback
confirms. So 0.8 ns leaves about 0.3 ns of margin. The size of a delay
step changes from board to board, from 50 to 62 ps on the boards I have
tried, so this setting is likely to be unstable.

The upstream default, core 180=C2=B0 and tx 0=C2=B0, works better here. At =
divider
2 it puts the clock edge exactly half a UI from the data launch. On G12B
I saw no data-write failure with it over the full range of the delay
line, 0 to about 3 ns. At divider 3, which patch 2 uses on its own, no
pair of phase values puts the clock in the middle of the UI.

tx_delay also delays what the card sends back. On G12B at 1 GHz / 3,
core phase 0 with the clock delayed by 800 ps makes CMD13 fail, unless
the CMD input delay is tuned to compensate.

A write test is destructive, so the driver cannot really tune the write
timing at runtime.

We can't do write tunings so the setting must be correct by design.
A setting as close to the edge as what you propose here can cause
occasional write or command errors in the field.

In theory the T7 still share the same v3 IP as the G12 but it can
behave differently from what I measured, so I may be missing
something. Can you try the default phases at divider 2, without the
tx_delay override, on the VIM4? A sweep of tx_delay against core phase
would also tell us a lot. The sweep must separate data-write failures
from CMD-response failures, because tx_delay moves both.

I have a series that sets the clock timings from the divider and adds
HS400 on top.

https://github.com/jbrun3t/linux/commits/amlogic/hs400/

It still needs some work. I'm hoping to post it after the break.
It would be great if you could test it on the VIM4.

>
> Lucas Tanure (5):
>   arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
>   mmc: meson-gx: support HS400 on the T7
>   mmc: meson-gx: tune the CMD delay for HS400 on the T7
>   mmc: meson-gx: run HS400 at 200 MHz on the T7
>   arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC
>
>  .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |   7 +
>  drivers/mmc/host/meson-gx-mmc.c               | 173 +++++++++++++++++-
>  2 files changed, 174 insertions(+), 6 deletions(-)
>
>
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> --=20
> 2.56.1
>

--=20
Jerome
