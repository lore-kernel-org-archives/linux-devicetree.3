Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373319;
	b=aOaRd8fLK8fGBZqR+0N9IjmNoBOar8vRA62VUZIrpK1zGvz0UlRjgyRk8CWZTH8zoWU+
	 /aKmEfNNI3xcRrcisAniaRzkFzD2OpOUvWAjto5rBmUGp61yqnJ3KSEQbc152Awc9PzSZ
	 8npf21EUnUyq0/UYy8C74Q8YEuUZ4A6s3/Z+raMKUcl1L2YTtqHsSf8h8S4zr/MYUiubx
	 N7oB+dM2XGS8yum9+eRG5KnAiKQFSyj7KaST/U8WZmFHjZ6X2FjtwumS0q0vUnEy9W64n
	 IU33qm0C1MoyhJl2x0AMqRcIw4+Dj19LLZ+/JSGEpva02n/t485T7IbcI4mZu8Bxzxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QmknwwZfmAQT3iUobeFuNc+GEGys1e/EGALQCRsEAOk=;
	b=bYmoisPuV96RSxhwqTLDkFoP+uVutG9QI5za4Qcluz3QLestyoUyCAekGwA9e64NBVdK
	 28ZWDJ/VTPrpp9jcvGVYguEqgSjBtecOA70vWFEHvQCekRnVrRHP64yEY+vSd+56mw4XC
	 MENo3U/fguaNDffqeWMGStzXZnh8/eBlN9Z/GwMoz63S7uDWCivKXqCD/ld8SBKk0Lf3q
	 yDBPMyq9yS08iIuSK9NVbfoxmEFFdsJR0BHN7/rhZou/gjJgzI7y9hG6rB+n4+uONMvFZ
	 Rk93PJMmFGA8kfTjRrds5TDisgNF0uaftUVinmv90vl/dAMzTdnsKOVVmQ1/PeyxQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYuQ75H9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5302D606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYuQ75H9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26741F000C2;
	Fri,  4 Dec 2026 08:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373319;
	bh=QmknwwZfmAQT3iUobeFuNc+GEGys1e/EGALQCRsEAOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jYuQ75H94qxd1tLm9a0BpMujEr2vQCGOa2e3JzjKBdZl0hqx6G1kTDhhDLoyo/F0T
	 wXC6Iord2CQ1x4JFbT4QRQmyurWD09PAD+lbLgjNhCrGzztzihmvP11deZTrBS49Nm
	 09gIqakEy1rIS6CW4s3Ns/l9WBMrclPmzFBD4jhqUndngWXNabCxVYxYiOz8I0oZbf
	 O3+QIh6Eaa6SMKUg4AV/BG7soVWMcrWxQNAbiiVk130Dcm7Zb8DkitUXHuidZrsZAV
	 Qap8DDBwdSwDAneQWuT3VQhxd0+qUbk0JdSJa4cA9Jn0OAdKTFDrc01nACwEDnAEtW
	 2dcCF4NNxsDJQ==
Message-ID: <sashiko-outbox-249400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sa8775p: add the Titan
 camera NoC node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204075339.4077387-11-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-11-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:35:18 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: sa8775p: enabled cam_icc can deadlock
  icc_sync_state()
--

commit 1a04be8f715c4df91cf4f30e9e3b22dfaac1bc8a
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

arm64: dts: qcom: sa8775p: add the Titan camera NoC node

This commit adds the cam_icc interconnect node to lemans-embedded.dtsi so
camera clients on SA8775P can vote for bandwidth on the Titan camera NoC
and AHB paths.

> diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/b=
oot/dts/qcom/lemans-embedded.dtsi
> index 0be39bb9de1e1..308c05cd6d1a3 100644
> --- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
> @@ -2001,6 +2001,53 @@ videocc: clock-controller@abf0000 {
>  		#power-domain-cells =3D <1>;
>  	};
> =20
> +	cam_icc: interconnect@ac1a000 {
> +		compatible =3D "qcom,sa8775p-cam-icc";
> +		reg =3D <0x0 0x0ac1a000 0x0 0x9400>;
[ ... ]
> +		#interconnect-cells =3D <2>;

[Severity: High]
Can leaving cam_icc enabled by default block icc_sync_state() across the
whole SoC?

At boot, of_count_icc_providers() counts every available DT node with
#interconnect-cells into providers_count.  With cam_icc enabled, that
raises SA8775P's expected count from 16 to 17.

Unlike the other SA8775P interconnect drivers, CONFIG_QCOM_CAM_ICC is under
CONFIG_MEDIA_SUPPORT (m in arm64 defconfig) and depends on camcc (default
m).  When either driver is not built or loaded, cam_icc never binds, so
fw_devlink timeout recovery skips it because dev_has_sync_state() is false.

Because icc_sync_state() is never called for cam_icc, count stays below
providers_count and synced_state is never reached.  All 12 physical RPMh
NoCs then keep their INT_MAX boot-floor bandwidth votes active, preventing
DDR/NoC frequency scaling and low-power states.

Marking cam_icc as status =3D "disabled" here and enabling it alongside cam=
ss
in camera board or overlay files would avoid counting an unused provider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204075339.4077=
387-1-atanas.filipov@oss.qualcomm.com?part=3D10
