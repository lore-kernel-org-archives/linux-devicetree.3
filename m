Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674344;
	b=U3ycAgdV25LYDvN3E6iAjh+9UBNyPCwJ1Seo6YVjwXDl3Het/jgGimDEri1oF8x1QsXJ
	 ZJMDfFW5XHmtYJqfalsKn9rtsGoDWDXqjnM9R/o4f9bMtWWxKzQHbWrGLT8uPxahHezYZ
	 +n5nSyfaG5WEfT/CXIVYHZcnfnfrCevxK2RPSkAOw8zXMjsDM8CX4f+YRS5/Ykwm46SGC
	 hKH5vS0HqrFzaxYHKeTr2FwPRjchHP6DbXYy0FQcJ+zmcGgBrnn8PZVr08FtX8exKnARX
	 TsFI2SZChRYYtMo8o6hWOXC6GCkPZ3JluyBmjfAv5/f2ZN4OEGFc9uNR2YQ8b8KmiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hNIE6EY81+WtjtI+nT1TjEqQKKOtTIeU3ateTQ1xMtM=;
	b=FfUsCB+VN4dg+YMlXmQAHAHGyIzlXOPvE0PlZlkGMhSb35fXjeA31KDDPyPWVR0bRVlv
	 QshX9/FcK3UwSIKkDS2pV2IZJ1mDS82XA5Zrzf+LzND/7+04uMxn4tqJLMpXrJd3jfuYm
	 +SEKjtKf6kBJZDU2bhf4jqQD9zko+zPDAvCZ/omrT13TWIxPPcXkZdH0/2V7XGreKjaGc
	 MGStdJ7Sx1fCTM/k2KU2GMX7bKDNW7Mt3HgOrCfrDqHt9kqjzMZPO22EIVLTWqcHaMhqT
	 aOyvA28vBrwuxcM13QtQ7eFd/flH+ZyTTG6BKJPiOKLyO4khLK7Glu7K61Q2XaNXwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0M+r7wa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E50F606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0M+r7wa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296691F000D9;
	Sat, 19 Dec 2026 09:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674344;
	bh=hNIE6EY81+WtjtI+nT1TjEqQKKOtTIeU3ateTQ1xMtM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H0M+r7wad3EZRgdoQ7oKnWYGH8HEipD7zgCwjk1PreGfeCoQePGmBAVaecGegkE5R
	 buBE7rlI3ChRtftwOHsLZpZbRYbOK0DLXSyuTA7V3sdy+H6t4IesvYOBaTMIVpSVbY
	 F1ZcOFKJbACNPxmngnwtRt7lr+KskyxquBYlbh90l6lsrLorc5wlWqIHn/0Sar001+
	 5XgIxwmtQiTD1bQ0O0JM6euWox5VQnhRGvdGB3nwTkXoN9Lrhz+XEiw0H850654Dnl
	 Buqv0XzRXLCMtyDmaXe/7O4OPrBLWYQ82P2XxY7wURjwzwCSTFPttKIWWyrLWc/hjf
	 WzfbfmpvScFHw==
Message-ID: <sashiko-outbox-279311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/14] media: mediatek: vcodec: clean xpc status
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-13-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-13-kyrie.wu@mediatek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 09:59:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: mediatek: vcodec: NULL deref in mtk_vdec_hw_clean_xpc()
  on 1-reg DT
- [Low] media: mediatek: vcodec: wrong enum indexing main_dev->reg_base
  in probe
--

commit 663ff36abcef260326de88483f5deb9dc55619e1
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: clean xpc status

This commit clears the XPC status register on MT8196 platforms inside the
decoder hardware interrupt handler using a register base copied from the
parent device during subdevice probe.

> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_hw.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_hw.c
> index fa0e13145252b..e75fe79d02d7a 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_hw.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_hw.c
> @@ -61,6 +61,34 @@ static int mtk_vdec_hw_prob_done(struct mtk_vcodec_dec=
_dev *vdec_dev)
>  	return 0;
>  }
> =20
> +static void mtk_vdec_hw_write_reg_mask(void __iomem *reg_base, u32 reg_o=
ffset, u32 val, u32 mask)
> +{
> +	void __iomem *reg_addr =3D reg_base + reg_offset;
> +	u32 reg_val;
> +
> +	reg_val =3D  readl(reg_addr);
> +	reg_val &=3D ~mask;
> +	reg_val |=3D (val & mask);
> +	writel(reg_val, reg_addr);
> +}
> +
> +static void mtk_vdec_hw_clean_xpc(struct mtk_vdec_hw_dev *dev)
> +{
> +	unsigned long flags;
> +	u32 val, mask, addr =3D VDEC_XPC_CLEAN_ADDR;
> +
> +	if (dev->main_dev->chip_name !=3D MTK_VDEC_MT8196)
> +		return;
> +
> +	val =3D dev->hw_idx =3D=3D MTK_VDEC_LAT0 ? VDEC_XPC_LAT_VAL : VDEC_XPC_=
CORE_VAL;
> +	mask =3D dev->hw_idx =3D=3D MTK_VDEC_LAT0 ? VDEC_XPC_LAT_MASK : VDEC_XP=
C_CORE_MASK;
> +
> +	spin_lock_irqsave(&dev->main_dev->irqlock, flags);
> +	mtk_vdec_hw_write_reg_mask(dev->reg_base[VDEC_HW_XPC], addr, val, mask);
> +	mtk_vdec_hw_write_reg_mask(dev->reg_base[VDEC_HW_XPC], addr, 0, mask);
> +	spin_unlock_irqrestore(&dev->main_dev->irqlock, flags);
> +}

[Severity: High]
Can dev->reg_base[VDEC_HW_XPC] be NULL here on MT8196?

mtk_vcodec_get_reg_bases() allows a single reg entry in the parent
decoder DT node, leaving main_dev->reg_base[1] NULL, and
mtk_vdec_hw_probe() copies it into subdev_dev->reg_base[VDEC_HW_XPC]
without checking.

The binding in
Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml
also sets minItems: 1 for reg and neither requires a second entry nor
documents it as XPC for mediatek,mt8196-vcodec-dec.

When a decoder interrupt fires on such a DT, mtk_vdec_hw_write_reg_mask()
dereferences NULL + 0xc under irqlock in hard IRQ context, causing an
oops.  Validating the second register base in probe on MT8196 (or
checking for NULL here) and updating the DT binding would prevent this.

[ ... ]

> @@ -166,6 +196,7 @@ static int mtk_vdec_hw_probe(struct platform_device *=
pdev)
>  	subdev_dev->hw_idx =3D hw_idx;
>  	subdev_dev->main_dev =3D main_dev;
>  	subdev_dev->reg_base[VDEC_HW_SYS] =3D main_dev->reg_base[VDEC_HW_SYS];
> +	subdev_dev->reg_base[VDEC_HW_XPC] =3D main_dev->reg_base[VDEC_HW_MISC];
>  	set_bit(subdev_dev->hw_idx, main_dev->subdev_bitmap);

[Severity: Low]
Should main_dev->reg_base[] be indexed with VDEC_MISC here instead of
VDEC_HW_MISC?

main_dev->reg_base[] is indexed by enum mtk_hw_reg_idx, whereas
VDEC_HW_MISC belongs to the subdevice enum mtk_vdec_hw_reg_idx.  Both
evaluate to 1 today, so this works by coincidence, but reordering
enum mtk_vdec_hw_reg_idx would silently map the wrong register bank.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D12
