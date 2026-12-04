Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388525;
	b=QyIu7h0coGf8pONl6hFqmU7OFekIEpqDDH/p5DMaQ6u4IUqDol6afv4e9RQg1iR++GPr
	 c+yFejjDb6Ykr4sU4Vq29RluNZGyZIv/2anCXPijKEkuaXcBu9ixYwXIvbtiCPIYLVcCk
	 suEqYmvg3NDfHnXTR/ZXo1i4bEmOA2Rxg0SUHcNV2yriiGfW3fMDVw/ZcI1uxRCQGkvyv
	 mKG1zR2JLJgkAf8IqdEHEwPjTr5J+tT7erb8jKYVdGaJAEcP6BHUihJKyPvZicJwam2tt
	 0xqxfFrpapLLGiHi9IvdIOgF4AcrGD7HsxL9qn8jZCBKVJtRlib2oTUQBNJe4Xl3QiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=;
	b=btnRIAMOgk9Iha8Q86udWNZWV5Kxg3GF09uGs9P17QZwHENQYgSO5lvGxcGdY6DEM4Zz
	 xnQTMdlxet8Idjt9yxmB0vdTXcaJeAhXBOby0gMe54en56BTRczm/HglPsKnKvoZJ8lHq
	 t1X8XZ4U+ZE/0Q/EGomE7saMeQaR0qaZE4qPaRAOS5lZQgNlR2SeBBNKy8PC23ow0t9t4
	 m83Qn3dTl6cc3aBepTy0l0mBIwBP+eXi44Y+8HpKmJPl86lXeAB2TPMjqRfSQ7cqrw/01
	 twlS6qhVpz42yd0BdjRLl4UtKytO2p0mIBHdM6qZPLMMvAo85DaijmX201eZUTz/2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OkykxKPX;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380DE606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 12:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OkykxKPX
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so471184a12.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 04:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796388524; x=1796993324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=;
        b=OkykxKPX/ngcAF+KW1++SM8jb0x3WWvAMxy9F//hLEk6qqT85+VRqi/tNeD3HTKfDr
         8c15ivd3mPxUyP6SM3I4tyOOnqLIA8FKDtxZNHbiehOQcFeGr01pX6xC9f9xorsTs8qE
         Ll2iLmRQ/F4N4pMQZ0o/XO8tRPYC/1EyB5nBFIhh9IBRu3PcBIz0RT8JG8nnN9kv2kRp
         17NEtLk+WIlFJ6JTc32DXO4tanCoLLNyALxbNHfgmog8r9T4YhN9KQ2iX3c1nwmXRvma
         Uo7lIUfdq+GJ7itncHbtHXtOXC2xFU5zFsG81V2asy2QsvGH+QsviBaQvFA0ScPYSjP0
         Mj7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388524; x=1796993324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=;
        b=0zDyWElPWrhlaRRIH/Cc4Ey0wpSVeZ0zZEuEvz+T4HlRzX0bvmCdLP0iVaE2/wc51E
         RBIozzz6LEX/J6VwFwZON4rR96r2hPxMov3VfLKXddcnmb+UvxTtKbfBR3c8Qf5DE6K8
         UNX5e0mKLPwSclnUwnM1il2/Xg9UvHukAPi9wtbYbSP79xzYsQCms04G1s9vs0eu556c
         jMW3xFRDuOXvUyRzQgeBA6ku4JkV22MADSWxDbnGtqZqvlWPE1UItVNVaXBWntBrNw0j
         WZZ6NtfoAcGxkjXq9MfpDS9oEPUj/AjmDjPsymcoCTudRJ45dVQ6O6RbQOfl0WwqLYXP
         XXDg==
X-Forwarded-Encrypted: i=1; AL+hErEJ4imgNlbOn71dziQHDp9OGgHV/1nHCs+1hY1r9MfHl/mpjqO4st2R5GO101nH7CncLXFW/jKMaFYl@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z3nuUV021TnJph7DhI52KBFn4Yw3014wgXeImNJXvxf+7iOnu
	o6asabaTCIRCi1KkLJjn9gxCh7j0wtsOjScCh6RXrzpMYFk6ghJZTIfSxnvA40CNgA==
X-Gm-Gg: AZFdTZf7gZUjrUkg42vhe6irIpGLZIjWkpGJSv3mM3LeTHy/TAuamDvJPHVIrdweQXu
	cx5H4ROkv4NDojLZq+vRxkPlzCsGI9rSXEP9uPqqDjeCitdK0Qfdlw2rl4WQFUFDUt5Rc4f3z0y
	HtRHi3qiwqPMmF7yP/HVmtD9KAzyYXpt2d5ltLhaIf1pJ0JBlqlPyq2Xc5EyHastr9hvm/OM3OH
	2gONkR/c0ZnmFdYfbf9QkxZ/Chxl0iT7CKL0lUkhSY4Ma19rKCV+2eaiCh6Q0D18fOAbw0ybjMI
	AXG1tWLiOrBzYFubPxLKxoXUj+L/gs11dhqrhOxXJJKS98SO+BIxnQTB6aW/0OKqfEc2lpfnT4s
	VkZz6gxEAwPOrmNYFi5dui38HvNfUjsw3BWxvKFBlcq52XWrUyTTZDkf8oGNDShl5HreUtfbFui
	QKAs/zsMYcBuyaCZRWP5pZPqt2SvsbwlCbGYIiiKtXi2cNzJEm+HWWdjaIiXpwsZctDQZMLPvTb
	ttOnG3kSF3UJBwr9OASvHbfzLHeaZkefhQU/fQayMk1DEqlKWFgp0bYRPLxgFfGpLHchgCtTFVv
	an7VcGWlx7qRE2Zd1M/wK51XX+8LlOIlXgP0jho54agRQLe4CdBlwDZiodWJ3GGa7CjgYnIvclT
	4WXHPjikZo903NrrbGXo=
X-Received: by 2002:a05:6a21:178a:b0:3e2:7643:3098 with SMTP id adf61e73a8af0-41562b1536cmr2071526637.67.1796388524334;
        Fri, 04 Dec 2026 04:48:44 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1234649eesm1345405a12.4.2026.12.04.04.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:48:43 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: maxime.chevallier@bootlin.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Fri,  4 Dec 2026 19:48:37 +0700
Message-ID: <20261204124837.4080821-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e2b7cae4-92e9-466b-984e-b7331e420e13@bootlin.com>
References: <cover.1796106489.git.jjc@jclark.com> <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com> <e2b7cae4-92e9-466b-984e-b7331e420e13@bootlin.com>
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

Hi Maxime,

On 12/4/26 13:35, Maxime Chevallier wrote:
> Do you know if this is "gen 10" specific, or just for the AgileX5 series?
>
> Because if it's only agilex5, then you shoud create a .set_phy_mode()
> specific to agileX5 that could call the gen_10 one, then do this pps
> trigger config.

I checked the HPS TRMs for Arria 10, Stratix 10 and Agilex 7, and your
suspicion is correct: this is Agilex 5 only.

I will do a v2 with a .set_phy_mode() specific to Agilex 5.

James
