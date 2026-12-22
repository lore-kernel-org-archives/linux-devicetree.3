Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955128;
	b=FU61ku2mYssGvCU/Zfo7jc9DVgf5RIC7bYrTaxvQyvvcMFhYbFpAvuUde+DzCnISNJgK
	 umY3+JGW9pJlksY7AvYn6lNvwDMfDOGtJvfYrasBItnQoKa5paJJtxqZc3YdsnDGnxo5A
	 jH5M/D0YS4teg/RtHj4Kt2+vXxb0GzMTeVXZDNJyl4XsNCHPlbsAWEqUCAulnOGz5X0PA
	 XJ5z2582eXXWq375QuKOuPR7binOGC/Z2cRKB1t26zzQWGgniku9tItOv8Vaoq91NQsAO
	 OoXcuSFPvHB5Uwv6U+CfqO2Dku5LCdblh+J80OpP1W2nXWwaR1rwJFzshquU9+1AM6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8lHUGyndzudJkrpPZ8iW4LoVOQPLrnePrDioQ7ASdDw=;
	b=2EiDNFT8b6r8BMERJCyy6tjkLZAfqYaAbOEkH/Nqi1rLW5YvOpkx/Vd4unyePGXWUkZ4
	 snZ45b57TTuCDSCnXBk73qjOeN5OodrOFsSGtHgPFLUhwsQ3uwcubY5OA6O+O4iSU05pd
	 6vwIEPY6+aQ99wIEj4hLSGIFZyrvR6GxE6gceosZ7dLIEW139cQVkt9vpDcL9tZI+mRMv
	 JnUg/1qnf3ycvKT06t5Tjh06qo7VPJFY6mlqDkQgnZTYbfVONQ/I/ySMfvNpo4N13CoQD
	 YczbVihup0GnHmHb/I1I8AYP1L2g4MihXVEW5lFFzIHUR0xYcj5iGPumPFkVJAOFRyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+HGZH6z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C994606A31A;
	Tue, 22 Dec 2026 15:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+HGZH6z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4CC1F000D9;
	Tue, 22 Dec 2026 15:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955127;
	bh=8lHUGyndzudJkrpPZ8iW4LoVOQPLrnePrDioQ7ASdDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y+HGZH6zt2m0po+P3lB4PqKB8l1h4HZhE3lO5PcThFbHLTXGW1LG25AtSzETJANYR
	 +NTmksFvFI0h8m0udnQAy6vgNPAij8am5mm5OtKAcEWMZ4uqx4YMAbQ87qLScDnPqP
	 zZtd9Zb/7bSdJVVNNEO6nhEKGGKYwjU/ZwFs5ExDak63cYl+DfP7FU8qZf7Ai6hPG5
	 ms7KHVOVM2QfKAVdCTYMZjXDHN1eIBLiExEKpNd8L4Lp7WQ++qGloXdGQEjkm2HzVn
	 eh077tADaW++7w6RSchj+L7vQhTZ5lvJSbSJ87wbzXQ6Fnbphj/DfQ21tQMYbdHgKl
	 +frCLCo6mI1zg==
Message-ID: <sashiko-outbox-284566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 3/8] media: uapi: Add CAMSS ISP configuration
 definition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-camss-isp-ope-v15-3-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
 <20261222-camss-isp-ope-v15-3-ad8c9aa52cef@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 15:58:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] media: uapi: commit message cites wrong header path and omits
  GLUT block
- [Low] media: uapi: camss-config.h omits luma_k formula and offset
  bit-depth scales
- [Low] media: uapi: contradictory output width and indexing in
  camss_params_glut_v1_5
--

commit fa0bbea9e2cd76423375559c93da05b25e77ffa1
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

media: uapi: Add CAMSS ISP configuration definition

This commit adds the UAPI header defining ISP parameter block types and
structures for the Qualcomm CAMSS Offline Processing Engine (OPE).

> Add the uapi header qcom-camss-config.h defining the ISP parameter
> structures used by the CAMSS Offline Processing Engine (OPE) driver.
> This includes structures for white balance, chroma enhancement and
> color correction configuration.

[Severity: Low]
This patch adds include/uapi/linux/media/qcom/camss-config.h rather than
qcom-camss-config.h, and also introduces the gamma LUT block
(CAMSS_PARAMS_GLUT_V1_5 / struct camss_params_glut_v1_5) which is omitted
from the list of structures above.  Should the commit message be updated to
match the actual header path and block set?

> diff --git a/include/uapi/linux/media/qcom/camss-config.h b/include/uapi/=
linux/media/qcom/camss-config.h
> new file mode 100644
> index 0000000000000..9f317906f5de5
> --- /dev/null
> +++ b/include/uapi/linux/media/qcom/camss-config.h
> @@ -0,0 +1,226 @@

[ ... ]

> + * RGB2Y - Luma (Y) coefficients::
> + *
> + *   Y =3D v0 * R + v1 * G + v2 * B

[ ... ]

> + * @luma_k:   Y output offset    (9s,  0 =3D no offset)

[ ... ]

> + * @kcb:      Cb output offset        (11s)
> + * @kcr:      Cr output offset        (11s)

[ ... ]

> + * struct camss_params_color_correct_v1_3 - colour correction matrix

[ ... ]

> + * @k:       per-output-channel offsets (typically 9s effective)

[Severity: Low]
Should the RGB2Y equation include + luma_k to match the luma_k field and
the Cb/Cr equations?

Unlike struct camss_params_wb_gain_v1_4, luma_k, kcb, and kcr in struct
camss_params_chroma_enhan_v1_2 do not specify a pixel bit-depth scale or
neutral midpoint, so userspace cannot tell whether neutral chroma is 128
(8-bit) or 512 (10-bit).

Similarly, k in struct camss_params_color_correct_v1_3 is only described as
"typically 9s effective" without a deterministic bit-width or full-scale
reference.

[ ... ]

> + * Each table has @CAMSS_GLUT_SIZE_V1_5 (256) entries of 16-bit unsigned
> + * output. The number of significant output bits follows the width of the
> + * engine's internal bus; the upper bits are ignored by the hardware.
> + *
> + * The module maps a 12-bit input to an 8-bit output: the top 8 input bi=
ts
> + * index the table and the low 4 bits are used to linearly interpolate
> + * between adjacent entries. Entry i therefore represents the output for
> + * input level i/255 of full scale.
> + * Output range: 0x00 =3D black, 0xFF =3D white.

[Severity: Low]
Does the output width of struct camss_params_glut_v1_5 depend on the
engine's internal bus, or is CLC_GLUT 1.5 always 8-bit (0x00..0xFF)?

These two paragraphs contradict each other.  If significant output bits
vary per engine without driver scaling, that breaks the engine independence
stated for enum camss_params_block_type and darkens 0..255 curves on wider
buses; if CLC_GLUT 1.5 is always 8-bit, the bus-width note is misleading.

Also, with the top 8 bits of a 12-bit input indexing a 256-entry table and
the low 4 bits interpolating, index i corresponds to input 16 * i (i/256 of
4096) rather than i/255 of full scale, and the interpolation behavior for
the top bin (i =3D 255, inputs 4080..4095) is unspecified.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-camss-isp-=
ope-v15-0-ad8c9aa52cef@oss.qualcomm.com?part=3D3
