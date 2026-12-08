Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721317;
	b=IE/JYrSe1Dr8k2uV0NcM1zLQo5321bx5cgJ9Z7Z/CBbBjUqYmRPf4+91VUMQFhuB99LG
	 i8T6i5ZcFFgZseAwh9wrXQeLoiIpIDdl7NxXUJssogXNiybmOCGcsukZq7FU3xitdxk0g
	 Vlrj5M2IjxJK+txOiI+6MkVdDA97PWi6cwOEo3u1TgOFbwe3mMOLwkpnBvPxbjFXGZFGB
	 sDF72I/huD0gLRRXhRCqxM7U0BSGlVl+PBQ/vlsQ3KNQT41GLxdTNfvIuaBCZIZN5KA+h
	 ntky4HnrSSrJhJPNI5h8xyF0vII1hCBRzqoA3fh3ArBieq/RaHUfe0uEh6gJm/3XVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dHqEAG2U6nf/XjtRMnZOIL3d3CFehxYmuvyeCxu6AcM=;
	b=FDPTADuC8LbQTrKaNR0l1D1S6EnpRmaxLCLypII9SHMsLZ1ajPw5NG6RVKMUYKDMmgbj
	 AsAdj9seEIsMXjg0annWVP6cqAufSB2FCHxCnxp5JZD/d188NjdLP8KO6lVDuYeim6BrL
	 l7qRYOn/IepwK7hwhtLDy7dyruyOEoJtPkG0bky/ug7lBzwEVQ5sVPTV2gnUVUZjcl+Bl
	 XYXPQn8LNbX27APMAfAb7PXRdidf+aUi2+hUDWZwSgoK2FqA23K4qccC2z00VE8tDLhAw
	 YiAMNTwYut0umFd3oKMlhGpwsgS/+HKvMqEh+1SxRFwemyGj74tWb3Sd56PD+1tWQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwMDff6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E57606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwMDff6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F581F00A06;
	Tue,  8 Dec 2026 09:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721317;
	bh=dHqEAG2U6nf/XjtRMnZOIL3d3CFehxYmuvyeCxu6AcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AwMDff6qe71BEZExqyxrqbCsWBeStIt14mjdLoa460PCR+XWtjeV7W/In3ioqGDVH
	 T5+fAqbBep6wzRqOsCrAU6f3CLsJGZgrozFRbyZiNVOoxHzHRjLuruE2nPUn4z05xL
	 joOUTvxzuy3b3YFSU+sO7xxh7OA6v2YtdtXiV1bBm2vuQ2/YCFTVLdhbudeKfd6g8c
	 2wQjGnSlRwTEZC2QVaxHzwk6CcbXqc+qHPw4xozDddjxc9VHDMj3jLEmtYMczVbFkQ
	 wB+wnO3lvawJLtcZ6GQRkWTVRILrnBMxx9P/14aWCVUlzEomeRZ+2ZX6OtLolJcDFR
	 gai4oGybv380Q==
Message-ID: <sashiko-outbox-256060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] arm64: dts: qcom: glymur-crd: Add ov08x40 RGB
 sensor on CSIPHY4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-glymur_camss_dts-v3-5-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-5-29cfeb218683@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 09:15:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: out-of-scope Tested-by trailer on glymur-crd
  patch
--

commit e06c8f262c3b7cd8fe891cf60fc40de1bf1c0cd5
Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

> arm64: dts: qcom: glymur-crd: Add ov08x40 RGB sensor on CSIPHY4
>
> Define ov08x40 on cci1_i2c1. The RGB sensor is connected to
> CSIPHY4 in four-lane mode.
>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3=
607OA)
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

[Severity: Low]
Should Christian Cortner's Tested-by tag be dropped from this commit?

In the v2 thread, Christian Cortner scoped that tag to patches 1-3 on an
Asus Zenbook A16 (UX3607OA) with a 2-lane ov02c10 sensor.  This patch
modifies glymur-crd.dtsi for a 4-lane ov08x40 sensor, and
glymur-asus-zenbook-a16-ux3607oa.dts does not include glymur-crd.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-glymur_cam=
ss_dts-v3-0-29cfeb218683@oss.qualcomm.com?part=3D5
