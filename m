Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974879;
	b=4afFxqhbjPDfpDLcMHMRO9BXdfyAK9nAsA/AwiPGUo8N032WzU+J+d9dP4a4TOyIbt5v
	 jckUOKWiarWcA00Ug0ugojb5s6iK6HVwgIjEraeuiF4KS2nOKAPGRYockeSQjPwd6xTlu
	 LT7AUL47rtsSwNrgOac+THxmyYVEi5fAeeaofobQdmRYOSGbhlWZKn0WI7eqvDAaoGOiX
	 kkhKumw4ic0fRgz1ioh+kw5dW79JNcvPSpxqOlZ4FeVSopJ8x3qcA9wpaOn9J0Qv/e7Nt
	 QUGVmcuwwr7cE6AnkRn2rQhXuYjOoJdLoPVVMpXY4ZuuHIRnNQ3bZH7ltpleG2JGnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f1zGIPxERTGPayPC+gOVY3yGZ0uJkKB64d0Dk+LcxMc=;
	b=eKK1TeWLckz+tAtjIIy5SIPr0IQpR050aoVeSWfm7LXf2LCnXo8tuSgJggWkME1m3501
	 uLziC8//83mgC9vd8vPA4Rr/6m4RVwdEprJV8MV+jweR8/yIs2Y4OP+iNloULFbmsJ+h3
	 8QuEquIBMfRmrwTobA9lw6bsjCcfQJxbuPKocC0pcyrD2BAsKm440OpEX1PRutSQlApFO
	 d5h0y5y/0ivYJChzosndNKo7MX6+U6N2Avob6R2ZluNgwyMHhPOfKjhDflM1zW4ojZNp/
	 TDePW3GertDZrTpv9Crad+pTRo5xNeCvf9kAmlMDErVyCcnFeXcMli39OfH41fmrIjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBYZOi8+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5CB606A338;
	Tue, 22 Dec 2026 21:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBYZOi8+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07A71F000DA;
	Tue, 22 Dec 2026 21:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974879;
	bh=f1zGIPxERTGPayPC+gOVY3yGZ0uJkKB64d0Dk+LcxMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBYZOi8+6cWYTqI83704ASTi3mf+dN4Ti9r8YPWhfw5/nFJGwqA8akFNRiFV+LqDl
	 erAWRk1Td/buqdoRUWDFlFfkf58dqzY2RjsgLv2KUOIuDActmeVSqWySKZ1qcAKunz
	 237ZVH0wvTAWw5vEbtKRrXX18feZlLQDzDhbpPzU2/lOWofH3jRXtG/W5drwyNGO5c
	 OzvL9H0NUWXpS+MIeNXqiiJpYkoQ5yMoB6WPh1rzrX15VHX8mfiI5ghs00RDYPW9g6
	 3xJDzFc6QEUwykq1my7DDr7wxkW30nMg25KWVFBOaTpxOdCnO39DTobN5sflg+dhFM
	 +Fm0Bw5QjCvIA==
Message-ID: <sashiko-outbox-285038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/10] media: qcom: camss: Add MSM8952 resources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223-msm8952-camss-support-v2-8-840b98d8183a@mainlining.org>
References: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
 <20261223-msm8952-camss-support-v2-8-840b98d8183a@mainlining.org>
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
Date: Tue, 22 Dec 2026 21:27:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] media: qcom: camss: CSID2 power-on fails in
  vfe_parent_dev_ops_get()
- [High] media: qcom: camss: vfe_get_ub_size() returns 0 for MSM8952
  VFE1
- [Medium] media: qcom: camss: missing CAMSS_8x52 check in
  csid_src_pad_code()
--

commit e50d48778012fcda7234c49306e416c32e59b988
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

media: qcom: camss: Add MSM8952 resources

This commit adds CAMSS_8x52 and the MSM8952 resource tables for 2 CSIPHYs,
3 CSIDs, ISPIF, and 2 VFEs, along with the corresponding DT match entry and
version checks.

> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index ea746dfca5060..68dca71083d69 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -536,6 +536,182 @@ static const struct camss_subdev_resources vfe_res_=
8x39[] =3D {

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
Should csid_src_pad_code() also check for CAMSS_8x52?

In drivers/media/platform/qcom/camss/camss-csid.c:csid_src_pad_code(), only
CAMSS_8x16 returns sink_code directly, so CAMSS_8x52 falls through and
exposes MEDIA_BUS_FMT_SBGGR10_2X8_PADHI_LE and MEDIA_BUS_FMT_Y10_2X8_PADHI_=
LE
on MSM_CSID_PAD_SRC.  CSID 4.1 does not support plain16 packing and
downstream ISPIF/VFE on MSM8952 exclude those codes, so configuring an
advertised 2X8_PADHI_LE format fails pipeline validation with -EPIPE.

If userspace concurrently sets a 2X8_PADHI_LE format on MSM_CSID_PAD_SRC and
enables V4L2_CID_TEST_PATTERN during VIDIOC_STREAMON, csid_configure_stream=
()
looks up that code in formats_4_1 and hits WARN(1, "Unknown format\n") in
csid_get_fmt_entry().

[ ... ]

> +	/* CSID2 */
> +	{

[ ... ]

> +		.csid =3D {
> +			.id =3D 2,
> +			.hw_ops =3D &csid_ops_4_1,
> +			.parent_dev_ops =3D &vfe_parent_dev_ops,
> +			.formats =3D &csid_formats_4_1
> +		}
> +	},
> +};

[Severity: High]
Can CSID2 ever power on with vfe_parent_dev_ops when MSM8952 only has two
VFEs?

When a pipeline using CSID2 powers on, csid_set_power() calls
vfe_parent_dev_ops_get(camss, 2), which checks id < camss->res->vfe_num and
returns -EINVAL otherwise.  Since vfe_num is 2 on MSM8952, powering on CSID2
will always fail with -EINVAL.

[ ... ]

> +static const struct camss_subdev_resources vfe_res_8x52[] =3D {

[ ... ]

> +	/* VFE1 */
> +	{

[ ... ]

> +		.vfe =3D {

[ ... ]

> +			.hw_ops =3D &vfe_ops_4_1,
> +			.formats_rdi =3D &vfe_formats_rdi_8x16,
> +			.formats_pix =3D &vfe_formats_pix_8x16
> +		}
> +	}
> +};

[Severity: High]
Does vfe_ops_4_1 support a second VFE instance in vfe_get_ub_size()?

In drivers/media/platform/qcom/camss/camss-vfe-4-1.c:vfe_get_ub_size(), only
vfe_id =3D=3D 0 returns a non-zero Unified Buffer size, while vfe_id =3D=3D=
 1 returns
0.  When starting a stream on any VFE1 line, vfe_enable_output() checks
if (!ub_size) and fails with -EINVAL, leaving VFE1 unable to stream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8952-ca=
mss-support-v2-0-840b98d8183a@mainlining.org?part=3D8
