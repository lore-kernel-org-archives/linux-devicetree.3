Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398240;
	b=a5zNznsEPYE5E0JQmJla1gMVJzMIr5nothhxdjIIYN9k0XW+PlWcwwfAESYn/NT80soQ
	 uC/kZzZ2t7qQkG3ylYoZmtI+v+MS3kP1V60JiHAfa+tOLowMvqFKCiEfBkLHQzbI7xe+V
	 NbeiPcm7Z/XeyTNBXj8MsGkM5jdIQ962VKy0l1ulbwijKetJiXAdiRFmibpn7sPg+i1g9
	 +f0dGyXNaH38FQzLH3SNyUl5Fpy+55K9eGzT06dVCbrB5Yf/w9u9IZ8nGAUXyzlDo+PKr
	 nSACGxGsTyeL9SErrIvpTs70aWoJ1nA9Gyr4EORi1KKux3RpFQg6hx4vKRztW1aVEXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pF+01odDpab913O9B5OEYHjT3eaoFk7GZ8GRVC1cXYM=;
	b=kLkSV92cbiK8Cw3zx79Q03L8g9uIe7r3G4tJ+LP5o8h73Gbxv7ImWFTc77Z+l9Of7edF
	 mrTFbhdSwie41MEI48iglTTpOeq/oiQWgPeJFUW4b1Doxz5509+K5ZuGiWL0Bb6mL/grO
	 46X+8FDAFl75v14osgHnbsigdQmfdpRmDs8qTMQMEtgX2PDKoTrS6h/Bhz6EMNGBv3WaX
	 +bOX9HtZl6tlCJoJ0HXn3Y3xM2DBcc5tQ1ah2YIGg/0FSbUG/kGow/6fonAARcmE+4uxI
	 BSHjNvyihv1w6J6sLMTK9V4qWzu7Fo/DkUoLDe7/xuzUPdHXTCp8Cq4gmye01Dmnz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYDbTKsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290BD606A31A;
	Sun, 27 Dec 2026 19:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYDbTKsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54591F000E4;
	Sun, 27 Dec 2026 19:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398240;
	bh=pF+01odDpab913O9B5OEYHjT3eaoFk7GZ8GRVC1cXYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cYDbTKsl/yjIkT+k10T6cNzh/8cIBBiOExgXV72YA8w95ROadivMCmxPSYDgf8Gqi
	 ZcVD0E3XXFgwFME7M/vi004DAUpu5RceUOZdY0RnEHvIcvmsWmGdI8NObAPMCMduR8
	 DcyMz3qjOPPYQ5WaCnimL0q+KQUdA28xWAEaWuNo7NnOJ4V5mllnrce+Y0FmSmQzvh
	 rBFjHvkF2dFEoWpUT0Eb6CEvLS7DbWHuNWE8DKDEUpd30PkXV6ZL2sFci0fYtFn/5h
	 SA6VcwsOJWsXUl+0JeOf1LW3JTgW6KXha4sFjmPCmFZJ149IzxcE1PMrugWqZcwwbP
	 HCUo1M9Y8ld1g==
Message-ID: <sashiko-outbox-289763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] wifi: ath11k: enable support for WCN6851
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-sm8350-wifi-v3-1-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
 <20261227-sm8350-wifi-v3-1-855d557c8922@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 19:03:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ath11k: mid-enum hw_rev insertion shifts CFR relayfs
  chip_type values
--

commit eac5caaa0e603bcae21ef6e11d2ba1036683d911
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

wifi: ath11k: enable support for WCN6851

This commit adds support for WCN6851 (WCN6855 hw1.1) by adding its hardware
parameters, MSI configuration, MHI mapping, and PCI probing entry.

[ ... ]

> diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireles=
s/ath/ath11k/core.h
> index a0d725923ef24..29727ee94bfca 100644
> --- a/drivers/net/wireless/ath/ath11k/core.h
> +++ b/drivers/net/wireless/ath/ath11k/core.h
> @@ -147,6 +147,7 @@ enum ath11k_hw_rev {
>  	ATH11K_HW_QCA6390_HW20,
>  	ATH11K_HW_IPQ6018_HW10,
>  	ATH11K_HW_QCN9074_HW10,
> +	ATH11K_HW_WCN6855_HW11,
>  	ATH11K_HW_WCN6855_HW20,
>  	ATH11K_HW_WCN6855_HW21,
>  	ATH11K_HW_WCN6750_HW10,

[Severity: Medium]
Does inserting ATH11K_HW_WCN6855_HW11 in the middle of enum ath11k_hw_rev
break userspace CFR parsers for existing hardware?

ath11k_cfr_fill_hdr_info() writes ar->ab->hw_rev directly into
struct ath11k_csi_cfr_header's chip_type field relayed to userspace via
debugfs.  Shifting subsequent enum values changes chip_type for
CFR-enabled chips such as WCN6855 hw2.1 and QCA6698AQ hw2.1.

Appending ATH11K_HW_WCN6855_HW11 to the end of enum ath11k_hw_rev would
preserve existing chip_type values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sm8350-wif=
i-v3-0-855d557c8922@oss.qualcomm.com?part=3D1
