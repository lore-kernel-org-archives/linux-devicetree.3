Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152024;
	b=mOy1NVbSffzK9sNUGCpSeR4eurwxZifffBLbxEHu8tXJdoYDMC5p/c4sJBSxNiydupqg
	 0wA7+kouP/0npW0qJKMxj6m/WLzWHueFOoR9bfWsSr7dYhBC7EmHqUJVXNBHSYb4dgvdi
	 eYnCmnAMUuuMBjA+h2PFGWsJVuBgjte1mb2NNr54zFhvhf4dvXJBbEbCDTWHTKJOpo83T
	 vbw6D2017hmsMHjbumvg9w70YEtYXAavpIvIBMfmJoME+ge+x8VjoBaquRBMRafWlUUY4
	 jJNUVd6ghKn+xR9sZDxb7+Mojf2ItnMDstLk5ypJMP/8iA9sMcfejSHU9xN1biFaeog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KuTtxVbiEFqsK2HUYGn7Ium2M3tnKHkwzD1u/wxs99E=;
	b=oOiCsNuAYOrNbQZRCpiHn0EqI2fE2xF1Nvnr+Imwh8QCd/Xi+jWThxP2x0fhfWCu3nMS
	 lYTe3qTH/uUEgjLt0ub8uu4Mvf9BRB8oAdcvyBm+3a3r6JFNXvCBPx7cE0Zf56rnmbYqX
	 22ScLeF1c85G5OWF7cLvP4gsbfOU2y6c5T4pIMMgS1LVFweczMl9IZQaMwf/zJ320LZg4
	 yqr3He1V+azMUmChGg7jQFsYWwNdjibLo/FCw+FjegC4l2mL7WfCpZF3dAs1JEV6sdacw
	 Yy/eSMUbxA1enQmdT5ddQyt+E9KzFawHwbp7SR6cchU09osQvUDf2iz59lykX9GGdpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6DRlnmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261E6606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6DRlnmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFC181F00936;
	Sun, 13 Dec 2026 08:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152024;
	bh=KuTtxVbiEFqsK2HUYGn7Ium2M3tnKHkwzD1u/wxs99E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A6DRlnmc5uXCdvNokJqtn80n4KOoACA4MBx3YMIeRLS65hnqi7KPG3+7iHwkzc5RH
	 8eIRflilxHoLbaJXFSLxffmwZwyJtf93KbhN4xmwU+S76lm24doNJ/GlsNmiDncJtg
	 2ROsTfFz9jdU1b7dxHm+HqhFVjoMy0AbS3qliqe+lKUTdCgbHOrAOXM/A98LTGOrfh
	 bCAkfFaKctbzeb4ydswZH7mZqhqpMfgk4TFwmuEO6/x497jyOE74Qnf3lP4e+udqQz
	 9wAqNgJe5XnlQVBpgMoqYjZ+h40IgsjEDLFqfJxR6RZyKXGxcipFNDBmqc2CXudu/6
	 mDmKOs8Wh7YAw==
Message-ID: <sashiko-outbox-266493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: iommu: mediatek: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-iommu-v1-2-707362ad3b10@yahoo.com>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
 <20261213-aries-iommu-v1-2-707362ad3b10@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:53:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iommu: mediatek,smi rationale contradicts SMI
  binding and driver
--

commit 377bda4c8a9470d90aa56aeeb568ebdfaf240a2e
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: iommu: mediatek: Add MT6983

This commit adds the MT6983 display and MDP IOMMU compatibles, a
mediatek,smi phandle property for the MDP IOMMU, and the MT6983 memory
port header.

> Some masters, the VCP video processor ports, are connected to the MDP
> IOMMU without a LARB: add a mediatek,smi phandle for its SMI common,
> whose power domain the IOMMU then keeps on for them.

[Severity: Low]
Is this description of mediatek,smi accurate?

Commit "dt-bindings: memory: mediatek: smi: Add MT6983" states that the
MT6983 SMI commons sit in always-on power domains and exempts them from
requiring power-domains in mediatek,smi-common.yaml.

In drivers/iommu/mtk_iommu.c, mtk_iommu_mm_dts_parse() also links
smicomm_dev as the runtime-PM consumer of the IOMMU, not the supplier.
The IOMMU therefore does not keep the SMI common powered on; mediatek,smi
lets it locate smicomm_dev without LARBs so direct masters can link to it.

Should the commit message (or mediatek,smi-common.yaml if the SMI common
actually has a switchable power domain) be reconciled to match?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-iomm=
u-v1-0-707362ad3b10@yahoo.com?part=3D2
