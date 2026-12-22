Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917792;
	b=3nQlvFc61leO585DQc5H+d9Y43FKerZYgiw2ECLE7qNuYnmTypmkDMbSkgC7UtCOOKoI
	 MS4glaX7r2E+XxK/eajJbMIBpEdTAskz+si3JG17Eymm8ZjOwezAcsU7hDAczbrBWFroL
	 NvlnsbbZr5J5YtvqXW0aCwoL1EstBlEY77mbBsk0Pm9rd8J9q8d1sxwhukfFTk0taJWwL
	 r8jTm1uzKbLMTk2cxCv9Lyr+uxVHbR3kldMgLq/+E7jKL9qz4v8NX29ENroF0cNyhRg/w
	 5UwFIgSk8nSvF+mORZQQKYrAzGFJ+Ur2LWIrjKhEMWH/3DcBnGN40/sl5DEL01tbCFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917792;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=CinCDuyWsrjIrp8DwK0aWXiV11YpKCMDkFDemUJrmiI=;
	b=j5HFENe2kjEvHyDvXD5A5Lkfb5OiDrH0XucgQ3DG7rZWoYnhnkFFsw49LrxACWrvQMkL
	 GGJbT1Cf5lfHVriuU53GAs585KhAwB8u95MMuYsi9GyD2/uUaV/i4zVM3ALoA3HuOPHEg
	 UnoLu80cok9CBjUOG2GMEz8uJ6ISWn12pbFqOANXuw4sK5xDSoc4O8vJKiBdJcrvOxcJQ
	 AIXuNE2Z87rAOpH+oEovpryfGT4KZyNYzOPKN9lseFfPQu6e+kc6Ld/qO+UuoIP2QDZgN
	 kM3zywaEgw3Ye0KruvcrxD5CYextZix5abPDKbHyxMsa3CaR9z0cU/SnDYZf9dPsS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=mARUPKYn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qZMjuuKf;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C38606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=mARUPKYn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qZMjuuKf
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id C938EEC02B0
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:36:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 00:36:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917791; x=
	1798004191; bh=CinCDuyWsrjIrp8DwK0aWXiV11YpKCMDkFDemUJrmiI=; b=m
	ARUPKYnHcwtAZhRfOtmgTLOhEOQwcWnV3RB+ejgUcE8wWJZ7HvPXYEK8kOUVwFSw
	djNWj5L0+TwEQzV8B1OItbcOFE/o+DVevFt4yVQoWtldfkeHXpXwoZyUwvo7OBj/
	ylStOFPNKE4E0jzbRGgHlPUOX8x48aW8SUp1k6WQ9dmHVwYwifgWRhk815rk7pmF
	i6mbMcBaoDL513YUYXAACaQAEVEYshWTwtrD/JWshYyuMw/o3j6c6eUwLd6tMoX/
	iE3ZDEwyfyDFfXH4zJwJg9Vbv8O2z3IzNUeiJqzjBg4Q/4fpwCSVi3W9I4TDl5VJ
	hr9aH8eN6p1EK8pXTHU4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917791; x=1798004191; bh=C
	inCDuyWsrjIrp8DwK0aWXiV11YpKCMDkFDemUJrmiI=; b=qZMjuuKfyuIx62VhT
	99Wo/nzWaGaXISYTCRv2ePpaj4GW4YlZyLOvOBFCpK2PRY0tespik/SzOAoel4Ip
	xrBK+mtORtW+4R3nSJj+nlBZyonzzHpgO8Kccj9C8nnxKqmUYpEojIOKyW1wZ6t3
	FNhXuP2dIRv0/Ft9aoRM2bu/3cHepwa2JWaqCSh2Ep6uuIKWa8Zxpt4RFlTE2tqp
	C6NBbciH8FxuUOubZVmZkJniDcSPSMl/pOl2v26cWC1Dqc/2oeIyixy+IH717fz/
	IdzCj5xHktPqYo+yzmdjictXkL9owUeJEYDopcK4rmkhfsktdGBXZBSNOOaiwTJk
	4FF3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917791; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:lAUQUDBI1D5wYMXjGjjrM7j9EVOPj+uMUN2oJEuwO7RgwFI
	uwcgqs+a05UH0eEbB8alVShr4JCJryrrNKdnmauuQnacRXtoIa9SWuuAwqqRKrd2
	Li71ka1FVPsTp/ByoH82IeLN8boZKRm7z4Ecaa4d6x1KCJINOYcecuTYhja0+sLv
	6gXL/HqKxjrRJGhwzMmpJ76oIW26Ba9v9lvCCmila6Fiqisjh2rZJcwSEl5NaCSG
	pUQuJpMmK3elbQRprSuGchYgncCxDzVOS/vuaxoNRyGwb0vPUrOxUizQkZAKUKRM
	DOdxrmjhnluQGOW3+8NQcWovyPfb3nZAHogDHKA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Gmo1Du8ubwjcuPWfIFEl1RbriZdVVmbGBbvU/1W0Gys=:HBuTeh+XM51WN4MQGsfTkMJHup0vR1XJ1edosceLhPo=;
X-ME-Sender: <xms:Xwwqa1wBA32YRyFGE6SeYAC1PsYG9TWmH1yqJr0uxSKJ4B98pc9pig>
    <xme:Xwwqa-qHtscnlbpjPSxnZcleBHsVTpt4Q5qs5aSp2lvoXwvlG8zsoHlTSLbZcy7QV
    cGI60O38dXwTcGJ3Nml-yl1NP_C8ccvjQ-av7e3SNG-9uV0TlC2Vfls>
X-ME-Received: <xmr:Xwwqa31Yiw7P-CO1J3pLrS5fXQaxk5JjhPWwbL3qoWzBtWrUZzmXGA9m_8OLbj_hO7PURMluvvUjSO7BDGqB99OGYNgjViRT8AddBFYJIw>
X-ME-Proxy-Cause: dmFkZTEjptFSMQNChIt2qBdJWbt98n/FSvtZSFO17O2fWA8zFFtt02N4vOnQ0btcg36Foq
    MN8JD2wqHU8Bbp+uNeoGE93Z+27dO3O0gUHdJvAuGGgVGD1Y0vn6OMeApYC/rfEDce6dLu
    /XobOHdbpHZzMGRthcZq2hi1HtxTyEWXLRvoiPxCLFiwTd11KvESV05OnNQAKml6eJpH9h
    6lVcIxPIc5zilxUMMUjY7xs/eSw7J6HG3tk9dqYhH7ldnxqg3O85C2bizH9LKfGgUReYVY
    fYWXeJGfL+OFqxGsg+rXLrMwI8/KQ0A0tvDgCbodUpla9SICInvnxzql3nhkFq+DoQyxNl
    1XldbOPYeXFvpaUOxsTxYx8nJixZWZT4nXgjHlHTIgQSJN936Ne9WESoE04XH9XQIEPV+6
    JPehGbBd1iSLyP109KiiNuFZiMv0dYL7pAmgvMs7KM3Ew4CYtC2Ct5h5ycDoMPZeFZA/wA
    I0CFZfRp0Ld99bqY0wV1bw93XIInehg2dCiZYtF8yLWU3qIq2UC9P+6komb2UZLldwXtCf
    OD6/pguJcExM4bbcU1E3sLe/9+vyJNDWBtVvoEp9pwxdW0m7jMO0PC8rCvCVMKNO3ivLma
    lQKhTwKD/u6xgcBVCXoJE6JNOTCsjRuGKr6C9df2xCs/TYI9wULDjuEiGtSQ
X-ME-Proxy: <xmx:Xwwqa3B5SZg9WTKBvUh9I73I8DmAdHat7GWR6nNZnRs6ef4AfTOgRA>
    <xmx:Xwwqa4NaUMwWKmSQiKpbIDpR4DsMGwm8iBmPSgueyRqKqXKNP-p9hg>
    <xmx:Xwwqa7QFzueJPwlhFM-pEPb-yJqxiQNU8xInzgt3NWBG0C37D_E_Eg>
    <xmx:Xwwqaw7Ivd-a6kt_it_ScncwgALfxA-Cv9uqjbZflWuQb-amiJaXxg>
    <xmx:Xwwqaz6UvXOYTISJWX4MlJl7NAeHifCQQ-2gHXSngNezaQ-g659L6BNv>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:36:27 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>
Subject: Re: [PATCH v11 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 22 Dec 2026 18:36:02 +1300
Message-ID: <20261222.reply-v11-08-eintr@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221115702.99742-9-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com> <20261221115702.99742-9-midgy971@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Midgy,

My correction on v8 was wrong, sorry. drm_gem_lock_reservations()
returns -EINTR on a pending signal, not -ERESTARTSYS, so the kernel does
not restart the ioctl. The replay comes from drmIoctl() in libdrm.

Could you replace the second paragraph with this in the next version?

    Jobs before it have been queued already, as before. If the error is
    -EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
    in libdrm retries the ioctl with the same arguments and the queued
    jobs run again. Avoiding that needs a two-phase submit (prepare and
    lock the whole batch before pushing any job, as panthor does), left
    as a follow-up.

The code is fine as it is.

Jiaxing
