Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373025;
	b=uUM+W/jcQq8rI98D9JP9ugok6aQS5xQbswi8d6aIsKEYaeesNF0tY3LVEHILIYrz00cv
	 Lc8G2hzIYKYUXflr96RGizmkVXy2I93iLkSpdt3NSiCXl25WBA+vahuEd4lahh2ipbyi5
	 UuizV/+9maxlsqwVXLRNDraoCIxjvGdMMx6/lqh/GChldXQT95SXKCRKQxGsPycIkq1Ah
	 dKjNu9eIoMFcJCNe9l4DQBuU4tpDYXRi9p//8EEXf2H6iwQg79Fb9PwrqB0oYWzlEunAL
	 PLlVU70PepeDeIxtoAEp/mn8LhbQt+kdp8kJKRR3ydw8tycWq1VcQvINvmBhj+vK/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dm7rt7GBVF/dhQkZ0OAO1MNdVH2P3F5+TC1arDyTmrs=;
	b=giET2I/JqvdpmdBZaTipD60T6wpo5Ng3hOkOyS73CkfdXBx1nmftw2cIkhGMZ1UT3Sn/
	 4GqSsQgU4v9GV7jynKeMijaF78s8LvdyBYexrd7spcQOJCWKvtu0L7XRVKIbgaSHykohS
	 2ivPxbgKGCkFFAAX0YsqbOlVENZoR6v242UGpDY0b16b6hlfrF75HnVHRlA7/lZoBS7Hz
	 sny7lZBoSsM2M2WgOKpDrK/Hd1YK4pe5Omjs/XWFe1gHE74jpSP3qBY/WJobFi0ubx2UZ
	 qYSoCb7PqR3YLgMRmELaeIWnfPtZJvn+lcXIYrbkSkcoMas0bsB8OMS1haoGI0rShIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3nNEn7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17260606A336
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3nNEn7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A981F000C2;
	Fri,  4 Dec 2026 08:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373024;
	bh=dm7rt7GBVF/dhQkZ0OAO1MNdVH2P3F5+TC1arDyTmrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q3nNEn7rznIMLBn/S78svpIjr15jvaZ+u7o+HkHjXEqIq+RToPGoodUmTemgltBLN
	 HL5jknL3oLv5k4SkoUCeLR1c/7AT5dmwm/k8IbaRzF6GxoTl7svbGDT7kLgj7VJIZj
	 vW1Lkp9a8F8pHxFCIpSpZQy+CCH2tOgMwyQkyJTCIExXazQiIPPSBwasRIbMP/g1Af
	 Z3whi8vHG80Sa9E5byzenFmMhRnToG7R9gthaIcV/jCkNr5qHrzY0/misVpuSgy+6d
	 AGC2cqPesltZqnSUJZqS6ZsqmIRIQyzbcntvUXiO/gifIlh93bHIxMY3+QzCSOArAE
	 7uqHiSnkvhQ4g==
Message-ID: <sashiko-outbox-249395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/10] arm64: dts: qcom: sc7280: add the Titan camera
 NoC node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204075339.4077387-10-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-10-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:30:24 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: kodiak: enabled cam_icc stalls icc and rpmhpd
  sync_state
- [Medium] arm64: dts: qcom: kodiak: cam_icc cfg path uses
  QCOM_ICC_TAG_ALWAYS
- [Low] arm64: dts: qcom: commit subject uses sc7280 prefix instead of
  kodiak
--

commit 71c9488946dafbd687b43c8969d6e6461f01f63f
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

arm64: dts: qcom: sc7280: add the Titan camera NoC node

This commit adds the Titan camera NoC interconnect provider node (cam_icc)
to kodiak.dtsi along with its OPP table, clocks, power domains, and
interconnect paths.

> arm64: dts: qcom: sc7280: add the Titan camera NoC node

[Severity: Low]
Should the subject prefix be "arm64: dts: qcom: kodiak:" to match
kodiak.dtsi?  Commit dd6edcd7d3e4 ("arm64: dts: qcom: rename sc7280 to
kodiak") renamed this file because SC7280, QCM6490, and QCS6490 share the
kodiak die.

> diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/q=
com/kodiak.dtsi
> index 10e9a5279ed60..b331a4461719e 100644
> --- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
> @@ -5179,6 +5179,67 @@ cci1_i2c1: i2c-bus@1 {
>  			};
>  		};
> =20
> +		cam_icc: interconnect@ac9f000 {
> +			compatible =3D "qcom,sc7280-cam-icc";
> +			reg =3D <0 0x0ac9f000 0 0x10000>;

[Severity: High]
Does leaving cam_icc enabled by default stall icc_sync_state() and
rpmhpd_sync_state() when the camera drivers are not loaded?

Because cam_icc is available with #interconnect-cells,
of_count_icc_providers() counts it in providers_count and fw_devlink
tracks it on <&rpmhpd SC7280_CX>.  CONFIG_QCOM_CAM_ICC is under
MEDIA_SUPPORT (=3Dm in arm64 defconfig), so non-media builds leave it unbou=
nd.

As a result, icc_sync_state() never releases the INT_MAX boot-floor votes
on the SC7280 NoCs, and rpmhpd_aggregate_corner() keeps RPMh voltage rails
clamped at their highest active and sleep corners.  Should cam_icc default
to status =3D "disabled" here, matching camss, cci0, and cci1?

[ ... ]

> +			interconnects =3D <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
> +					 &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
> +					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
> +					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> +					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
> +					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "cfg", "hf", "sf";

[Severity: Medium]
Should the cfg path (MASTER_APPSS_PROC to SLAVE_CAMERA_CFG) use
QCOM_ICC_TAG_ACTIVE_ONLY instead of QCOM_ICC_TAG_ALWAYS?

qcom_cam_icc_runtime_resume() holds a non-zero peak vote on cfg_path while
camera streaming is active.  With QCOM_ICC_TAG_ALWAYS, that vote also goes
into the RPMh sleep bucket, keeping bcm_sh4 and bcm_cn1 voted while APSS
CPUs are asleep between frames and cannot issue register accesses.

The adjacent camss node in kodiak.dtsi already tags this same path as
QCOM_ICC_TAG_ACTIVE_ONLY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204075339.4077=
387-1-atanas.filipov@oss.qualcomm.com?part=3D9
