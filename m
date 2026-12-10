Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931412;
	b=T0JQazERqraiw6t5/lfhaY/fooDL/D+iRsRlg1Rw6G8tV5U/fs7MKqmcXmA1fOxIBm6C
	 7uBANRcvTFJ4lBaE8WXdIt6p460MCZPq6uBJg51EArRzimrMsqbEEGsxKiTnuJpjNNFTN
	 aBO6PtG3BLe/R0J1POSL0L2TxSKdv89HTuAwf5Uvojv977R+GAI+FkRBELOTrIbZT4SnQ
	 8/RDWGokOya3tTJq6j/nBtJ99iWFnbCWFGg1cCbue/6mwjqo56Fzv/eFVVOQ66Ne2r1z+
	 JPqbo+DltbIcE1YMF4dNjbwgy5PqHY1Zt3dxTh88wCinNAqAOl/4TicodVxkXVBMVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
	b=PWBxHLKkbxGBbgkCvCX4Kn/fSJl4M6g2chtuO0vIGeJ+DYbTUwx4Gpyol8FHPuJ8fpj6
	 JqrbgJWJdvuwHaYHjFKYyQSQJgJtz53vcF0rPBcofFhn9jQnjJP7K07w1/5QOXn0VR5Zl
	 bDUWz6O/+XgfpY63ZWR+xQhyhcFhQZcKoLis4rB4L59+CSRX9Zgf5seFMTiTzyujqvyjc
	 lIzZTf63UVy7UdKxI3VNCBlU64ldLHZ+D2gX0rdyGBqA3gdJ2+krtMSOiEX9OWi48lEbI
	 z2R+aop/bQhhWRjb4s7Z9aTdL68N9yiYQnvAA8RkJDokIRyk7doxPcyc7D8VVnwtSoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArCt4VRX;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AC9606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AC9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArCt4VRX
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so1297485e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931410; x=1797536210; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=ArCt4VRXIKAgP6XlZLCpxjbunhb/dWXSwvD/YbQW1kocU70UEEJtRpdB74XQQRmVdj
         3cJu+paT3Lz3gtD89dqsCoXjzQ6H5htN6A9fQwrzc17WAn0/L1EZBkgtHwe4LnAx4cf6
         nQn4luwsqzEIr8PY33r7GsvdezLtvmW6XukQJDBoJF4Mf1DWLhn9x4lVnBviV3pWB/pz
         sJqo96t6K1ul4uURZI85TRW5ydMO0g28Rr9bCkMDEsJqBEFbI5Fh3w/EVi0HG6hebEVf
         dQ42al+rLhkD6GIGLAHmkyRDcBp7Mn9aOEyF5n35gTN0XLEhzaCPvuLkAgJeny6Gzuf4
         EAeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931410; x=1797536210;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=jcR2DJD9oxhrGmmZROn9onN0+ETk5JAJk7H7S1ieD8ZPl9mmG46oCqgLcu/3cOkrrO
         B4WLB+qNH3e7t+tP5ELJMb/+n+ZGYqUrZTl4Fkb3k5J7TQ1nH1FYeiZJ7JWxrXVmenHy
         ZAg9upg+08XOwCJzsJK2N/v2cpgUIRtw3gKWfWaBpxK3Nb6wnYfDAEwjKJSZQDQismus
         uBf/3PDKRuWKxVDKzO9Ot+VIa+ZoaszQEzktMUxUy4T9q5sjYcLhKvQq9j0qWJAkauha
         iD7LSXscH1XjkQ3EK3cqRD24qHidet1T2h+1i4NbRZl3WojDTjfD6+5+PknZfrzPTRur
         PZrw==
X-Forwarded-Encrypted: i=1; AL+hErGH5hpHAel17HLoJ+bfrkT8MXIyciLlqE/Bd0uKc182tQLJ8lGPkrhwXBP+ijIBsNGKcqc57BGXP75i@vger.kernel.org
X-Gm-Message-State: APuU4Z/KbBWtK+5CW87guu/8UvrLiWhxsr+8Rl60oR0xsbM4+CKkERH/
	miS1RMwUJBz/hwtVUfYnC1WPEVIonPl1XFXvXE0w9VzJ1OOklEHVDC4r
X-Gm-Gg: AZFdTZe6IskbNUMBYbyz0/nSmQde5uy2EO4uxg+t81c0dBWZT55/MJmQIWdW+dXbDJT
	UTG7eiJuLizfVK/ZFBN7Y0ZKXutkqYhDXylkiqzT8upWh6rjnGMwxveChku9yihNt/TZC/piVap
	QuhE+XMM2jzOzguARTyLWs1qMg5zD/Qd9NChb0zSFzqdKISZ39Em7bTrMJysf6HUC/aREvAO1Pp
	1siBeBqgRvCGBrhWaQFvZUlAy3i5tL7CBzH0vkxklakKgOO0hogJ+VXBx3WUqxYO0rf40gDgZ2w
	dHLIe81gGM2bRY5lSC3upmSkD7rVj4QHH7whtR7vgsCqoj9rMhvAOGUBmF6xq7JVkcUtPzFf77e
	J+9KPyOmGDdGoFx0ihNYy2AJLx6YzPGXlNygfEZ1pO4ooY17o8FRY54Y0BZOu6q9FyUja9Jupf/
	FAA/Gx8pg3QsRK2StXOqUyCqCuAAqeEkjtITMx2vLzFRgM8dJ1tagZIoI1NpW2wI3ejavibcxvj
	Nu5TGdhfs+r/54VnuQMD8V5+lS09FaN/Bk6kRhRBjfieLw+Dy56TusD/d30iZ6wgYlg2+VBY9WG
	8ASiigfnZIEzokmmnp8H9ZxEugYQiwhpZ4AENIOIZLkt3zNEFh9CsOkhrcZGTaTjzOaoK8JhZqu
	x+JAZmghn0WwDBi3STQjCFNvst/yrx11I2PRVok9Mzut0/+2E2iMRjyf4K9FBHB2eeSlb3uTkQZ
	M07zL43Gag+91qgvGFapaKiS97hIPRIRh6V3P0wpz/WQ+t6ORjyhsWUouQTmiuzB94QPPOwmrqp
	KGocxaRht+ZI+EJJqgr3dHcFR7u1COMIdy1xQL1Tqs2PpThZFCpgtkpiAn4LWViQg==
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr7136875e9.16.1796931409916;
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f2b355sm5177855e9.9.2026.12.10.11.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Vinod Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject:
 Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe host
 controller driver
Date: Thu, 10 Dec 2026 20:36:48 +0100
Message-ID: <nXbeYcJ3QgSiJr27JuaJKg@gmail.com>
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>
References:
 <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-5-alastair@d-silva.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi Alastair,

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

a few comments on top of what Bjorn and Rob already said. With the
SerDes node from my reply to 2/9, the syscon goes away from this driver
too.

> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

The driver provides an INTx irqchip, which can't be safely removed.
Other DWC drivers with one (pcie-dw-rockchip, pcie-uniphier) are bool
and use builtin_platform_driver() without .remove.

> +#define SERDES_PCIE_ITS_TAGT_DEFAULT	0x00000345

This is the reset value, and MSIs work without writing it, so it can
go.

> +#define PCIE_APP_CLK_CTRL		0x0800

The BSP never writes this register. Where do these bits come from?

> +#define PCIE_DEVICE_TYPE_RC		BIT(6)

I'd write the whole register in the init callback, with the device
type set to Root Port and LTSSM disabled, so the link can't start
training before the host is set up.

> +enum sunxi_pcie_clk_id {
> +	CLK_ID_AUX,
> +	CLK_ID_SLV,
> +	CLK_ID_MSTR,

These are the ITS clock and reset. They are needed: without the clock,
every read an endpoint does times out. The DWC binding doesn't allow
"its" as a name, so I used "pcie_inbound_axi" for the clock (like
i.MX6SX) and "mstr" for the reset.

> +static void sunxi_pcie_app_irq_handler(struct irq_desc *desc)

The INTx bits in SII_INT_STAS0 latch the Assert_INTx and Deassert_INTx
messages, they don't show whether the INTx is still asserted. If it
stays asserted, no new message comes and the interrupt is lost. The
driver has to track the level from both messages and retrigger the
interrupt on unmask while the INTx is still asserted.

The Root Port's own events (AER, PME, link bandwidth) come on the same
interrupt. The Root Port has no MSI capability with the DWC MSI
controller, so the port services use INTA, and these events need to be
handled as INTA too.

> +	irq_set_chained_handler_and_data(irq, sunxi_pcie_app_irq_handler,
> +					 sunxi);

Please install the handler in .init and remove it in .deinit.

The BSP DT also lists the eDMA interrupts (SPI 136-143). Without them
dw_pcie_host_init() prints "Invalid eDMA IRQs found", so please add them
to the binding as "dma0" to "dma7".

> +	/* Enable AXI completion timeout response and clear coherency regs */

The BSP doesn't do this. If it's needed, please explain why in the
commit message.

The Root Port also has a VPD capability with nothing behind it, so
"lspci -vv" makes the kernel print "VPD access failed". Calling
dw_pcie_remove_capability(pci, PCI_CAP_ID_VPD) in .init fixes that.

> +static bool sunxi_pcie_link_up(struct dw_pcie *pci)

The manual marks these bits as write 1 to clear, so they probably stay
set after the link goes down. The default dw_pcie_link_up() is fine,
please drop this.

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
[...]
> +		gpiod_set_value_cansleep(sunxi->rst_gpio, 0);
> +		msleep(PCIE_RESET_CONFIG_WAIT_MS);

PERST# doesn't belong in .start_link(), and dw_pcie_wait_for_link()
already waits PCIE_RESET_CONFIG_WAIT_MS.

As Rob said, PERST#, the PHY and the slot supply belong in the Root
Port node. I'd move the whole power up sequence (supply, clocks,
resets, PHY, PERST#) into .init and the power down into .deinit. Then
the core handles the error paths, and suspend/resume only needs
dw_pcie_suspend_noirq() and dw_pcie_resume_noirq(). Note that the PHY
needs the power-up reset deasserted and the aux clock on before
phy_power_on().

> +	dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;

(from 5/9) The BSP has no dma-ranges here. Where does this come from?
My version runs fine without it.

Best regards,
Jernej



