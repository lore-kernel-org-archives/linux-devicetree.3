Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928157;
	b=jqOdCBSxY4muNjkao6G7LzCkFpyOBlcrkhUdRwG98gYvQ3WNLHK8l9U+azLiGVOd//Cv
	 ySr8khZD+KKUfhYvOSe2m2wQS+FyPoen9DciDXn5AVOAxdYSDACGgP54cVIzpx0uKLUmK
	 rhuAMX+J2m9Pvd76eW/zaZA89IMvTfrxgSyuVmNgeCQ5cYB1zt385fPKkJLKVhjvXpNvl
	 ZxwTMJJMjU0OySgbIiMMFhxUaV7nVujOMqTcABKu1FSul1dOPX9MlrGLBT/0ubfQ/J1km
	 8+NX12amfYgNWut/THuSllVNwvlj9bJlm2kr/SFwc7Bvx6Tw4w/jH7C9Zg1fRy6j4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3NhYUCDSCdoh/ZiEjfSi5MIVCj/QPFstrjEDvVq+zDo=;
	b=EZdkniaKgJsO6NASq6qhSfRFcnSKGyfZpBemuEYV4LDlMN5gb7gJakT0xUh1cB8dOu6w
	 hw9vXCnLZ4pa8I9cQPaCShFBJTLvwXTnu6Qy52ZwEhnljSwG9Fz10nM8++IupKcyfvhHf
	 SLEgba2lbIWnX9PBatPXaCWO75EIyl7M6/BaeT4K7KezOBYYwxmly9DKr2F+6AunAV0a7
	 b/tSEJWGR/Qf3MtHmu6HWD2IQz9uCiJaBJmDY5BXCB80gHSOClSk5L/NpjpDiZoKaSH0e
	 C3cLNYGRcu92C7ODG5kZ4/XeWjtjhDfZQITDflrFXV6qb422Z8sW2uE0q9fM+sBQv/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QX9QY2ga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B968A606A33C;
	Tue, 22 Dec 2026 08:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QX9QY2ga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5833C1F000DB;
	Tue, 22 Dec 2026 08:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928157;
	bh=3NhYUCDSCdoh/ZiEjfSi5MIVCj/QPFstrjEDvVq+zDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QX9QY2gaQ5S5Ty0Q4b8GEFOOetjxUQqIKlv+d9BoMUxkgFqGSpUBqHKwYSW5sxZM7
	 XrZ4fvd2rtww8JH+rAiL0Lrt25dbaz1MkNLjYtre4l1PTMGcPiyNaHDAOeKi6VJ3KS
	 0mg4p22QtpCBehhr+RfHrm1Why0ucnMePJz10krplf5IY565TBbbonMLGbYwS0DwY0
	 jrfsliH8QsgbsMx9CowcPrtbj+pEnjX4FxAXMXEwahVkqViUEs2d4dnPcFuSl1O0De
	 Sg5P7fzYJ4nrkSp0ESaJNtOsC4dodrqL6TEw4FgAmDO5cPlKxUuZo0KctLQE2Y3LQ+
	 QRHYIr8qIEJlg==
Message-ID: <sashiko-outbox-283992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] media: qcom: camss: Add MSM8952 resources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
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
Date: Tue, 22 Dec 2026 08:29:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: qcom: camss: VFE1 streaming fails on vfe_ops_4_1 in
  vfe_get_ub_size()
- [Medium] media: qcom: camss: missing CAMSS_8x52 check in
  csid_src_pad_code()
--

commit 3e9810082aedbeb3b36fe74d32b38c8475ebb047
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

media: qcom: camss: Add MSM8952 resources

This commit adds the CAMSS hardware resource definitions and device tree
match entry for MSM8952, describing 2 CSIPHYs, 3 CSIDs, ISPIF, and 2 VFEs.

> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 8c939ecb2ec2a..33f8a3e6a9d8b 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -536,6 +536,182 @@ static const struct camss_subdev_resources vfe_res_=
8x39[] =3D {
>  	}
>  };

[ ... ]

> +static const struct camss_subdev_resources csid_res_8x52[] =3D {
> +	/* CSID0 */
> +	{

[ ... ]

> +		.csid =3D {
> +			.id =3D 0,
> +			.hw_ops =3D &csid_ops_4_1,
> +			.parent_dev_ops =3D &vfe_parent_dev_ops,
> +			.formats =3D &csid_formats_4_1
> +		}
> +	},

[Severity: Medium]
Should csid_src_pad_code() in drivers/media/platform/qcom/camss/camss-csid.c
also check for CAMSS_8x52?

It currently only returns sink_code early for CAMSS_8x16, so MSM8952 falls
through and advertises MEDIA_BUS_FMT_SBGGR10_2X8_PADHI_LE and
MEDIA_BUS_FMT_Y10_2X8_PADHI_LE on CSID source pads.

csid_ops_4_1 does not support plain16 packing and MSM8952 ISPIF uses
ispif_formats_8x16, so selecting those formats fails link validation with
-EPIPE.

[ ... ]

> +static const struct camss_subdev_resources vfe_res_8x52[] =3D {

[ ... ]

> +	/* VFE1 */
> +	{

[ ... ]

> +			.hw_ops =3D &vfe_ops_4_1,
> +			.formats_rdi =3D &vfe_formats_rdi_8x16,
> +			.formats_pix =3D &vfe_formats_pix_8x16
> +		}
> +	}
> +};

[Severity: High]
Can VFE1 start streaming with vfe_ops_4_1?

In drivers/media/platform/qcom/camss/camss-vfe-4-1.c, vfe_get_ub_size() only
handles vfe_id =3D=3D 0 and returns 0 for vfe_id =3D=3D 1:

drivers/media/platform/qcom/camss/camss-vfe-4-1.c:vfe_get_ub_size() {
	if (vfe_id =3D=3D 0)
		return MSM_VFE_VFE0_UB_SIZE_RDI;

	return 0;
}

When streaming starts on any VFE1 RDI line, vfe_set_stream() ->
vfe_gen1_enable() -> vfe_enable_output() checks get_ub_size(vfe->id) and
returns -EINVAL when it is 0, making VFE1 unusable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-msm8952-ca=
mss-support-v1-0-a709c141d393@mainlining.org?part=3D7
