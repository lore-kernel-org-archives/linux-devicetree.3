Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777219;
	b=YYhf/55xNj8yCm2tsf6WRsCiU9NGb1c++lTUwDWfLPlbbhxdifYOMBlFF4pcXAD952Gi
	 mgDpfTDM2lacVPXiYCAOI+DRk2SyIjT5e856pY5eIIx1qzUR7wJD+6ByxABlksnAIYQfo
	 VBmOlrIQXYVSKttbjC54MZMgiQeAnHd53toM8JS426hilngBZ8CYXWcxmah2w0lQQT166
	 8Dr2MQT7B5TbWsFG1qmqMikaR1IMnYTLzq49Jnfh+HMtXGcTgdJSnXD7sOJjGvm/8UWCc
	 x1man74Ux8Nu+p59hEC2z4X0BUQJHwNJLGf9MRCEm38wLUkbxt9sPUlfSJyDfQx6HEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
	b=nhLu9ZDAnnrfG5VqND4xG+iQlROuJVM2s09gcZ48X3Mc4jtUk0UyNdiuRbn/DQbPjra4
	 0bVzlaS7Yx2Y8V/O3cbDB4h2iuYDo3bfU1c9YYpun/RKld3DcGESoP3d9T7vDA7P2JzCD
	 z9WaP6Y6cSsSHNmgOfHYv+fxmOcFeHIivdOKfbyCHtE+bsXJt2McE6Uhr4CYsVPT8e/IK
	 AX2Msiu3gsIxVNb8k+F2/w5H/wNedoh2EwqkwIdyYduEJdgfvhWlTp6f0+Wun0QpAL4GN
	 C2sxNm6ejhvsrQqWozijY9KdPG7q40yUqOed/qjzXYbgcJl1pRmWGLduPoZY4xG2EJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jR8vjMG0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50BA606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 14:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jR8vjMG0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef23c94113so589120f8f.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 06:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777217; x=1798382017; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
        b=jR8vjMG0+F6p2tKnox6H4SrnK+PPenyr/TKqAagnjFYe8UOmhqkBUG/HjMXsWfy/NQ
         FlWp0FZHr7URQVz0EjTyBtQY/RANQwLpycQVuVfDbFDUmlUJqLhYnyBv3stB1+N3srIe
         xw3ahnfAIRaT75iV1/LM13rnCf4ewJDI3JowJWBBSC04ndT0L4qa6QCqxax08UF/aMQ+
         y2PTx/G64MBMp1s0+AwrEbf+J+r7zCtwl0IDZaoUymR2iD9jMepw77hgj9QkU0igCwme
         jypBDkyQYU9D6/M+CwIHqRParuB5haDpzJXiMyQZrQe9BfDqgxG4L1buZivDyIYaeWJ7
         BtSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777217; x=1798382017;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
        b=WNd7fXLwVO90XYSPyE4nafQUZKZ56NEYs3lQcPn062qKrtD174GvSDR+uSIEHb5LRJ
         EzHAH2TqIZ0exyUkS/9s6lb9XI8EMkwhgjPEaF6DEEVuks/bhPXq0CMefyXWe2WCcjYy
         voribv8PF66dcIFYDnoM7jvZcpvk9ylGs0cLWtgCD3t05A7f6iKR4FGx3UBDp+QlyZAl
         I/whNp3Ot27H/TjFekV9V+vZSDgQ9HfkMyKD8ghlMhPFWhZ9Tef4sDYZSU9iKeB7viWi
         3fldJoFy1PVBrmF3ou+ltFvyuYJkeyfCjChDBk/w75d5Nx/YczA3+Y3DEA17dq1tGea0
         xuSw==
X-Forwarded-Encrypted: i=1; AL+hErHC6c1rEZdTwRPdDtrqHSEcBxzSiFPjH+/T6IqhP6DeWGjMWC8Gc4ewqja9OJYiyXfiVGySEQE0xZsn@vger.kernel.org
X-Gm-Message-State: AB4q+uEAkSfl7XKf4EC+sv/Hc2EVoLWMocXf7pALSvutvZrJ7HHfJ32e
	p1jLOk0zbqJ8sKz+S9opiYXqSxyFrqgiiYaUGXwtU8JZAwPv0wDfqxAUAuSkW7eogkS5wuFAEEN
	mSBQG
X-Gm-Gg: AZFdTZeAoebg1lWzA9rXrWKLRbn+S/QA2a7WoXJQFQO5sDeFDsQtIgfTOtPfcr6xfK3
	iKcGGuOeaEdLjFl+3hkPg/M0oCRs7yUnjXQp/PvyHQ5XoWMhYN+da8PMWH7fVAFBrYNqmfeDBlU
	7LfwlYxUdYKb6BaoY90e43Zr9ZeDs0NM0ya5NyhGXjKPclp53bNfeSrm1BueBsCbt4Gw9IZpY6A
	GItgBggNw9KYh+SHQLUfYIvxaoCKDS5QxKe4ngEhkcaMSTgQdZtPI2fruVjWRTPvzpHPLQUw9b1
	couT12PNvP8VR9oL1j2BgGx6+o5mXsYbXQhoMI+Q1aVqGzQUvdmPqw3bg3lyyau0ayqrLWOqw8K
	uHQ8ju6/+RtpZhUtNqfibYO5Bn9JL+b3Y0A8c0FIKPMN7lQhY/jKNWadIn4vr5pKTomJEWdVwvL
	N5QPtnqW5goNPz3pPpVRwvc6ohFmc30nl/+2LViFQknW5630nRqILngA8NK/DxpSoMF230yQv85
	+KA/V4PelhWsPvfuRxmWGoYDcslAfbRgf96SPd1DEK+7qhav1uJg2GJJKDYv3DVoQ4/SalZoT6E
	KWWTSTVB/TcE04f7D5EHluT84Y4/owt5f39LgFuGBXG+aw2Z19IqIFFTOpnVtl+qy/zV1A==
X-Received: by 2002:a05:6000:4a0a:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4eee122b3c0mr7793628f8f.4.1797777217034;
        Sun, 20 Dec 2026 06:33:37 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm9683023f8f.20.2026.12.20.06.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:33:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
In-Reply-To: <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
 <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
Date: Sun, 20 Dec 2026 15:33:35 +0100
Message-ID: <1jtsk82f9c.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sun 20 Dec 2026 at 18:15, Chen-Yu Tsai <wens@kernel.org> wrote:

>
> This property comes after the common ones, so after drive-strength.
>
>> +                               drive-strength = <20>;
>
> Maybe the drive strength should be left to the board to set? Let me know
> what you think.

I'm not sure either. The drive strengh (and tolerable overshoot that
goes with it) depend on the function and the actual HW. I think it
makes sense to have a sane default. If another board needs somthing
different, it can be overriden.

I admit I've just picked the vendor value and checked that it worked.

>
>> +                       };
>> +
>> +                       /omit-if-no-ref/
>> +                       spi0_cs0_pins: spi0-cs0-pins {
>> +                               pins = "PC3";
>> +                               function = "spi0";
>> +                               allwinner,pinmux = <5>;
>> +                               drive-strength = <20>;
>> +                       };
>> +
>>                         uart0_pb_pins: uart0-pb-pins {
>>                                 pins = "PB9", "PB10";
>>                                 function = "uart0";
>> @@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
>>                         status = "disabled";
>>                 };
>>
>> +               spi0: spi@2540000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02540000 0x1000>;
>> +                       interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 23>, <&dma 23>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI0>;
>> +                       status = "disabled";
>
> "status" is always the last property within the same node. (I know it's a
> bit weird since technically the two *-cells properties apply to child nodes.)
>
>
> The ordering issues are fixed when applying.
>

Thanks a lot for this. I'll pay attention to this next time.

>
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi1: spi@2541000 {
>> +                       compatible = "allwinner,sun60i-a733-spi-dbi",
>> +                                    "allwinner,sun55i-a523-spi-dbi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02541000 0x1000>;
>> +                       interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 24>, <&dma 24>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI1>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi2: spi@2542000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02542000 0x1000>;
>> +                       interrupts = <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 25>, <&dma 25>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI2>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi3: spi@2543000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02543000 0x1000>;
>> +                       interrupts = <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 26>, <&dma 26>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI3>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>>                 gic: interrupt-controller@3400000 {
>>                         compatible = "arm,gic-v3";
>>                         reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
>> @@ -736,5 +813,20 @@ rtc: rtc@7090000 {
>>                         clock-names = "bus", "hosc", "ahb";
>>                         #clock-cells = <1>;
>>                 };
>> +
>> +               r_spi: spi@7092000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x07092000 0x1000>;
>> +                       interrupts = <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_SPI>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 53>, <&dma 53>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&r_ccu RST_BUS_R_SPI>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>>         };
>>  };
>>
>> --
>> 2.53.0
>>

-- 
Jerome
