Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603993;
	b=H+o/Wd+qT/63XJZjhx/7Xm0114cZa1s0JvWQ8f6BTN5JZM4Ob8oovZm5s5eSPksfLwzW
	 xbVtnuQMBup3tUNG2zAKp+APVTeypjdPeTetOhQK8ojZFuyyzkbw613G3B20WW/MsId4b
	 ZlHlN5kz2MH1UKnB3bFfpRg8hb+PR+q/dsvkwfDp3ayPm+sPG4mUL63pcNqzwqZK00UqX
	 5I62rvrH4K/8TDD5QBFpqf81idRIdakXfPlElhMSD77op4jFga3s01j81SUFz4ji/Bj5z
	 w3NNAdBPGWJgdnmgMCXLrNqcgyZesZB22Wp5TiljXMdrKbY1rGhKIRVH0VB5MIkhotA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DAu5whF5hoThwvgSkC8Rh9Hv9952tfig6whANKW+mr4=;
	b=ioSrVBy7QZa2LlkCrptdhAta2eizkRHAHg3v6UGj8Fk0jzT8WDhOmQ1XRH0MPksTWNOd
	 ijDtBqrkUMf1gxfUPkQBl4HGnF7MQX1FxBSm1SicB1hHtHLCoyIW4OuVKviBkgne5LGaJ
	 GSvB4u4d37PVxZFrw2T7sNd2sN8PvCi39Qw1j/Zy5hUPWjr3lwsXKIH6dI/xwrvv2PnJN
	 UVD7su3otp7hj6TRMCqD/FyApFM0de8iVWacbSq9bo2q8SHl26h69ljQONOeVlFOx7u6C
	 XXaBvTun/IANh5TRRUZGQOg3j5eRDPUVgvUFofa4Y4xB1Y2j3BK8hlJ3bwYH/UMg3OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpfH1a75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDE9606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpfH1a75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E68E1F000DB;
	Fri, 18 Dec 2026 14:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603993;
	bh=DAu5whF5hoThwvgSkC8Rh9Hv9952tfig6whANKW+mr4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IpfH1a75Ct0dyAkl/D14zpTO8Mu2EwUHxOsDGDd/BX239LT4Khf00/pXAooOz8ik5
	 cN86RaiPaRM7Ihx97KyyHl43TsmobaZKCKu7MbJAHAIk3PcVcGsCb5W78HPwLqQBeR
	 GB4IdfXBDIQ2hYil+X3ILJNKJlx3doAdxRU6tKElRthWdi34vMtZK2yqbL4diJPxLv
	 9xRvwErL/F7JuGdcZ2fc0KQ5NKkAlG21JTOTwr7Heh1yE+z5+A7Kjg6bw2cZ7p7TFe
	 Sg/pN4fgKKKkRRXikHnJOFd63y6TNAI5bV+lxub7CepHn5QvZfAulDKkmiqtwb1H5N
	 BNNCvUa44ZsVw==
Message-ID: <sashiko-outbox-277917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/10] interconnect: qcom: cam-icc: add the SM8250
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261218141704.3506896-6-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-6-atanas.filipov@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 14:26:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] interconnect: qcom: cam-icc: commit message inaccurately
  mentions rail levels
--

commit c791da02ff35f1ec966bedd155df3f21215412ec
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

interconnect: qcom: cam-icc: add the SM8250 data

This commit adds the SM8250 platform data to the Qualcomm camera NoC
interconnect driver, including the node topology, MMCX power domain
attachment data, static QoS values, and error interrupt sources.

> Add the SM8250 camera NoC nodes, MMCX rail, static QoS settings and
> error interrupt sources. The port list, the rail levels and the QoS
> values are taken from the downstream camera driver of this SoC.

[Severity: Low]
Is the reference to rail levels accurate here?  sm8250_rail_pd_data only
declares the mmcx power domain name with PD_FLAG_REQUIRED_OPP, while the
rail levels themselves are loaded from the device tree OPP table by
qcom_cam_icc_opp_init() via devm_pm_opp_of_add_table().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141704.3506=
896-1-atanas.filipov@oss.qualcomm.com?part=3D5
