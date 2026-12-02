Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206934;
	b=VBop+zKOeA+bWmY6EQKCm59+5pxskaX5inzRL6doZWeBl33cZbVixBv4J3DEx5F/YEYJ
	 lPsWqiFq82Q3QMdMAItJ6mnIBIqVyGwA8kFYmh0o1uv5nZ5yBSqX8XeTY8jmxRHwmAvpl
	 5inXf9W4NP5qUnKjT3/F+gpAoEr9XtAcOJaqLPq89H2N8RvkaxVZhOLWBInISj8OP+7fp
	 t3H5OqWOBMC978OJNTXA5GnvGwLdzQUWnWBusSX715opxzaPm0AuORFJ6RtpouLGbJ0wn
	 QKLKvL/dRDuez3fLjIp6FQNJ+POlZnvg2Zvi+K/cR7PxNJ8y6PBbkE0TlA0Fo4SGnUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NHhKhLA20eyPxr9l83p+4W8YJXpefe9DlkGHNePPdB4=;
	b=DTKnZp4zz+kjxoTuwQMFOTL9YsVwY2zGxOlO71TBIzCn7IBbUYdFM9ymghWDu4ZXFDl4
	 OMGouYRosjiWWXlxiFxOKcTYSolqYnJARn1INrisyfz7eWAR0Q/i6jttL0c13T3anWJuR
	 OaUiQO8GY8ialQ+xVgmxN4FRwzZ2ZBn3nmXk48Ho8TSBmmZyMaaZ9eoi4MdnQ1PGSxsJH
	 OUzZmQM3OX6N8YXvGsoTCia2F2p6f6IUVXaLCFi0xDKaY0dmIB+2ZhDsaqzwn33jkn4Lx
	 dHT/JaUcfLmRF+O1gJvadB6ZBWSdc7O80x4Zo1MtkAw1wwhrSEpVVUaQoEWl9z2POOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReSQXCL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361D7606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReSQXCL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4E21F000C1;
	Wed,  2 Dec 2026 10:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206933;
	bh=NHhKhLA20eyPxr9l83p+4W8YJXpefe9DlkGHNePPdB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ReSQXCL5BOrWUeT43z2NKINLNVmf5H1owkMCldek0zQp5eyKk/8RUtulkTrbYFma1
	 s77EM7TwsyCxPxY1Wt8ci1GkTH8It3br+mSkq3jOJ4Swctp442TSs2VzlkWYwsaMcI
	 zPSyMCdGBRrnnccZEPZqngeBmOiwjjqBXhvXwrkiRF0RnBJaUNUqTfA88zY0ZJR9XL
	 D0k2oR8mTx1cYwBNTtSX6c2QUb678ZprUAtMCWIxW/cO4Vi5It90AqEZ31LeDYho8Z
	 WkLJ1iZ9QF+Fcdruf11gjwKDXVvuPoCA9HgCT2DCL0xa15zpaOJ4hQufntD991K9ad
	 q6ASjMzSCgLGQ==
Message-ID: <sashiko-outbox-245440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/23] media: qcom: camss: csid: Add support for CSID
 980
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-9-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-9-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:22:13 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: qcom: camss: wrong dt_id calculation in
  __csid_configure_rdi_stream()
- [Medium] media: qcom: camss: race on reg_update and addr_update in
  csid_isr()
--

commit d1226f7193af8f57eddb4c47ad863bf85fd1129c
Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

media: qcom: camss: csid: Add support for CSID 980

This commit adds the CSID 980 hardware operations driver and SM8750 CSID
resource definitions for stream configuration, reset, and BUF_DONE IRQ
handling.

> diff --git a/drivers/media/platform/qcom/camss/camss-csid-980.c b/drivers=
/media/platform/qcom/camss/camss-csid-980.c
> new file mode 100644
> index 0000000000000..d7e1c72ff41ca
> --- /dev/null
> +++ b/drivers/media/platform/qcom/camss/camss-csid-980.c

[ ... ]

> +static void __csid_configure_rdi_stream(struct csid_device *csid, u8 ena=
ble, u8 port, u8 vc)
> +{
> +	u32 val;
> +
> +	/* Source pads matching RDI channels on hardware.
> +	 * E.g. Pad 1 -> RDI0, Pad 2 -> RDI1, etc.
> +	 */
> +	struct v4l2_mbus_framefmt *input_format =3D &csid->fmt[MSM_CSID_PAD_FIR=
ST_SRC + port];
> +	const struct csid_format_info *format =3D csid_get_fmt_entry(csid->res-=
>formats->formats,
> +								   csid->res->formats->nformats,
> +								   input_format->code);
> +
> +	/*
> +	 * DT_ID is a two bit bitfield that is concatenated with
> +	 * the four least significant bits of the five bit VC
> +	 * bitfield to generate an internal CID value.
> +	 *
> +	 * CSID_RDI_CFG0(vc)
> +	 * DT_ID : 28:27
> +	 * VC    : 26:22
> +	 * DT    : 21:16
> +	 *
> +	 * CID   : VC 3:0 << 2 | DT_ID 1:0
> +	 */
> +	u8 dt_id =3D vc & 0x03;
> +	u32 rdi_cfg0_offset =3D CSID_RDI_CFG0(port);
> +	u32 rdi_cfg1_offset =3D CSID_RDI_CFG1(port);
> +	u32 rdi_ctrl_offset =3D CSID_RDI_CTRL(port);
> +
> +	val =3D RDI_CFG0_TIMESTAMP_EN;
> +	val |=3D RDI_CFG0_TIMESTAMP_STB_SEL;
> +	val |=3D RDI_CFG0_RETIME_BS;
> +
> +	/* note: for non-RDI path, this should be format->decode_format */
> +	val |=3D DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
> +	val |=3D vc << RDI_CFG0_VC;
> +	val |=3D format->data_type << RDI_CFG0_DT;
> +	val |=3D dt_id << RDI_CFG0_DT_ID;
> +	writel(val, csid->base + rdi_cfg0_offset);

[Severity: High]
Should dt_id be computed from port & 0x03 instead of vc & 0x03?

csid_configure_stream() always passes vc =3D 0 to
__csid_configure_rdi_stream(), so every RDI port gets dt_id =3D 0 and the
same internal CID value, breaking capture on RDI1, RDI2, and RDI3 (as
fixed in sibling CSID drivers, e.g. 93ea81d16570 ("media: qcom: camss: Fix
RDI streaming for CSID 680")).

[ ... ]

> +static irqreturn_t csid_isr(int irq, void *dev)
> +{
> +	struct csid_device *csid =3D dev;
> +	u32 val, buf_done_val;
> +	u8 reset_done;
> +	int i;
> +
> +	val =3D readl(csid->base + CSID_TOP_IRQ_STATUS);
> +	writel(val, csid->base + CSID_TOP_IRQ_CLEAR);
> +
> +	reset_done =3D val & INFO_RST_DONE;
> +
> +	buf_done_val =3D readl(csid->base + CSID_BUF_DONE_IRQ_STATUS);
> +	writel(buf_done_val, csid->base + CSID_BUF_DONE_IRQ_CLEAR);
> +
> +	for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS_980; i++) {
> +		if (csid->phy.en_vc & BIT(i)) {
> +			val =3D readl(csid->base + CSID_CSI2_RDIN_IRQ_STATUS(i));
> +			writel(val, csid->base + CSID_CSI2_RDIN_IRQ_CLEAR(i));
> +
> +			if (val & INFO_RUP_DONE) {
> +				__csid_addr_update_clear(csid, i);
> +				__csid_reg_update_clear(csid, i);
> +			}
> +
> +			if (buf_done_val & BIT(BUF_DONE_IRQ_STATUS_RDI_OFFSET + i))
> +				camss_buf_done(csid->camss, csid_index(csid), i);
> +		}
> +	}

[Severity: Medium]
Can __csid_addr_update_clear() and __csid_reg_update_clear() in csid_isr()
race with concurrent updates to csid->reg_update and csid->addr_update?

The VFE callbacks (such as vfe_queue_buffer_v2() when active_num < 2) hold
vfe->output_lock while calling into __csid_addr_update() and
__csid_reg_update(), whereas csid_isr() clears the bits in
csid->addr_update and csid->reg_update without any lock before
camss_buf_done() acquires vfe->output_lock:

CPU0                                  CPU1 (<hardirq>)
vfe_queue_buffer_v2()
  spin_lock_irqsave(&vfe->output_lock)
  ...
    __csid_addr_update(csid, i)
      csid->reg_update |=3D CSID_LITE_AUP_RDI(i)
      writel(csid->reg_update,
             ... + CSID_LITE_RUP_AUP_CMD)
                                      csid_isr()
                                        __csid_addr_update_clear(csid, i)
                                          csid->reg_update &=3D
                                            ~CSID_LITE_AUP_RDI(i)
    __csid_reg_update(csid, i)
      csid->reg_update |=3D CSID_LITE_RUP_RDI(i)
      writel(csid->reg_update,
             ... + CSID_LITE_RUP_AUP_CMD) <-- overwrites AUP bit as 0

Because the read-modify-write operations on csid->reg_update and
csid->addr_update are not serialized, RUP/AUP bits across RDI ports can be
lost or retained, and on CSID Lite __csid_reg_update() can overwrite
CSID_LITE_RUP_AUP_CMD with CSID_LITE_AUP_RDI cleared before hardware
consumes the newly queued buffer address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-add-suppor=
t-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com?part=3D9
