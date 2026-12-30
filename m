Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613838;
	b=0IN4CNhmMUP3oNV33qDJe7JZMN+W9HbDG80yfHuMEC8IrM5j6hgM38P+shFpmo91tKU8
	 IzYqO59tACPEzWBl28HzT0hlkI6ipUmEq4auZo0x4a+eL8vprct3q2zrsJ523gmyrB1vV
	 V+kh0+hJOMXfgs4QDirRfQV9QKxRfLZtpzON4+cN/xhKPhJrL+oiomv3w4R7s3uez1J9Z
	 xGDg/I6OeWTiltLWIT2hBO5uobi2dqF8wFpMDZ2+5EzmLgs138yz6Z50hvQw4WEB51i3w
	 dioCvg9kzjg8wDwbjOzQ1ntLWjI4mzX7u0K3lYHvXEOiE6y3T9nESk5/MSIayRXMS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TymC/wg6GKDOCyJyrecWmbVw9qFIHwetUZOgbMBJyxA=;
	b=hmO1L9Uim613BWlterp05M9mIKLAcCzVP38KzIvUrY5jkw2QL8NQUNieog4CvmseLy5W
	 vw/V6r1EnjogVYWDZnxenI/V96XgIoIUdXmdMWRwTZLnprSUHwtttNG545xqZ5Tgr+bJt
	 wVfnzHfSyuOJ17AMApj7gMVS4c7pfsZlMRIYAfWotxANflsfESauai69bFlkCrP7XxFK5
	 1x3r/eop73zOYeySX5VsV2XwWmjBOvrvNwfN/9Xigqfj1iu5Rn91lyZbA39hYqx5T36Ze
	 71pjABkbT2Blw/JM86WI2tNobbrALjkivlfCH4fwkKEKY9CLirvfO3PruXf0AbvaliQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3rdMfi1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B06606A31F;
	Wed, 30 Dec 2026 06:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3rdMfi1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4798A1F000D9;
	Wed, 30 Dec 2026 06:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613837;
	bh=TymC/wg6GKDOCyJyrecWmbVw9qFIHwetUZOgbMBJyxA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c3rdMfi1G46WbXr89SZtJF8lhg/4paZlloNluDY2xWLDe3tK5IhMneSWPiaD8dmcX
	 gFMPyZnnPVyRy8X4Z9zLLr5VlxHUBmofDfOPAZ1lN/1RYP6DAK4hZVKNeNO27RY0EI
	 89Uh7ddhp6NRyCH5EH799bRI53Xfdvq91+vVPmBl/ZkFCZZqpxtlKsYeWC8TXI+B40
	 XscGgCdifnbeI9kNRwMk3SQVnOC4HXFxiV3pTFiQ4PFzp++/MWTIDQzjG7nOTV7W7X
	 kz/Y+ZOepbW+curwOnzAbq3TSSpTjzU6mPzymzf1R1jcj2KRBynicDwAvCdyi4Ze+B
	 yptlC/P3Pq/mw==
Message-ID: <sashiko-outbox-292399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] arm64: defconfig: Enable Novatek NT37802 panel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-b4-jshekhar-maili-dcp-enable-v3-1-eef0f904c981@oss.qualcomm.com>
References: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
 <20261230-b4-jshekhar-maili-dcp-enable-v3-1-eef0f904c981@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:57:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: defconfig: undefined Kconfig symbol
  CONFIG_DRM_PANEL_NOVATEK_NT37802
--

commit dfc0bea773da6846569b94832ceea06ac701cb2b
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

arm64: defconfig: Enable Novatek NT37802 panel

This commit adds CONFIG_DRM_PANEL_NOVATEK_NT37802=3Dm to the arm64 defconfig
to build the Novatek NT37802 panel driver as a module.

> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 40202afc5e837..7cbacfb965a2f 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1048,6 +1048,7 @@ CONFIG_DRM_PANEL_NOVATEK_NT36672A=3Dm
>  CONFIG_DRM_PANEL_NOVATEK_NT36672E=3Dm
>  CONFIG_DRM_PANEL_NOVATEK_NT37705=3Dm
>  CONFIG_DRM_PANEL_NOVATEK_NT37801=3Dm
> +CONFIG_DRM_PANEL_NOVATEK_NT37802=3Dm

[Severity: Medium]
Is DRM_PANEL_NOVATEK_NT37802 defined in Kconfig?

Neither this series nor drivers/gpu/drm/panel/Kconfig defines this symbol
or a matching driver.  Because kconfig ignores unknown symbols, nothing is
built, make savedefconfig drops the line, and make ARCH=3Darm64 W=3Dce
defconfig fails on the unknown symbol warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-b4-jshekha=
r-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com?part=3D1
