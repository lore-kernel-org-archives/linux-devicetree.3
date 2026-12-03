Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312363;
	b=Y+w8bhNg+kWI9qZrPv88xKMPvHpzSV89Wy92OGJVw7R/43fkl6PlztgHIqb4lspEBMKv
	 /wA9lBzoyLhBgznQAcljRV37eY93t9AGxEFoyMF1FyQSYXoGU/leb/rnQGlok7TWUdlMf
	 dpg+10k3n1TYELthL9YXh90GBPHuHnTAlIXHNDOZOEsYawUveuEOSYX/dMi2dmWYJe6O4
	 rqBsNXEsIm0BbWKvo4VeQFfmyTQdlaWM/QPLV5TRgzzKaqXsoEYw/5FMR0StIoBm/WMHI
	 Cf47bXxPak3QkKW1MSX5+XIYe/DvKd8iA3AvZMFXAzUSjTCDs3eWbeaO1pROGyRjFcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YzFlCVfsQP8jKRo31Ivl44siPcNCwI3UvU6X94n/K8w=;
	b=uSvdHgxwy/ZlDpeltyzqwL8Gfc3T5tnKjId7mIuKWpPoS+vXiUsaFS+uuLV/AX1sSaQf
	 9IgSBk4uy2/b09sPnEmbylYqPTxdDnGwbn0oCFtQ7pbPr+ryeKU60lbvet1liHmfKVzIL
	 Lx3vLgKwrlBAzUDgtjHox9ric77JOmHxhaWl2fQMi0xO9ygAiJmutMaMkhn4Tk9f9Q0uK
	 Rfb7vXkj6lbiMbivvHKlZtKCPgA07pG/GtjfJ3Jhm1F+6ifqjmf2uTuUaSECnM6mgoaVg
	 +EhQFFtEYNz951p/TTp8umaCWA6GLKujNtkbWObyDAYVBPb9N1Bp5TetqyvF1RxAWAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyiZ2cMe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E13C606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E13C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyiZ2cMe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so368554eec.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312362; x=1796917162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YzFlCVfsQP8jKRo31Ivl44siPcNCwI3UvU6X94n/K8w=;
        b=xyiZ2cMe+sYHC6tR2Z5ouGcbCasjP97aRnulJrhH3i9MBNWy/IEWVpFxIyc0V3HxoX
         Pb62Xx02x4elfAnqmmuXhyh1+85MpbfHy3b+OZ5kx6Y0uHeD+fzg3x3udwtR/kt/wUK+
         XAVlIbFIe+IOwkvYWOpKJDOcshv5t7rza7IvNKjjUDP5GkrV8Gvxj/BzsB7TL5hQg881
         qz8U3XO+YHWkqFFtzrzcB8UhgcrtbYdbz0DTln/y8pAwtwXMCQ+AIq4PNivjSthrjrUg
         nlruG678UxqiXsZNZi4uY9yTCpEVMUMgARttEsU50jg89KIL34DKr8P8ELQhTdoXmeUV
         aKWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312362; x=1796917162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzFlCVfsQP8jKRo31Ivl44siPcNCwI3UvU6X94n/K8w=;
        b=AkzWHcDbk+06lDz2gTdrMzTnInsn29b1DHxk7c6osj54OnsNKcX9z624UTJuqciKik
         wgencIJeKnBOHvFP81bIlOCnvMMTfzUKS1BXEvQZcUBd6WTgh7XHJ7hbFVCYtVajJFhL
         LIZZA7aKC5R4CfYtOT21QAm3gV2jOZuqlCvlzLZ5TjbS1D5AgRN1rEnaQBqsSJCZnl3N
         YAJ0uLBwterWPsQ2l/gY/jHGFsFPF5F9pzNXTok8K8fc6NBPRJZQXIG7YLlLb8GED2sI
         TRsYE1HdrnSwuYYeqaVyaLrHHjNOzeCHq6z4QD4ztCLuvEHmjM/RYrP0t8TdavwRyAQo
         7iXQ==
X-Forwarded-Encrypted: i=1; AL+hErEl6YQMqt1Cvsd689xTT/Cgd1mAK3HMCuObtEcsV9kOINjNMV658Q60p3dqyGptrjWhVEoIZG7iXmP2@vger.kernel.org
X-Gm-Message-State: APuU4Z8zl6L09XZ4+ANzmjFWA5l0gW1azLM4e049RzT0RU3QxpI0OnmP
	MBw+TrmjJ5hT3ha5EEXaR9zTU+ocMZJgBAui/xGGgtmArzHKTc5+K4C7
X-Gm-Gg: AZFdTZcgKe15evxBpCfotk5z3UwezzS2Kferv3MQO7iLD6woTYyq94SV7tL2pw6lHHj
	tJx7Ng9Du0cLg86qh/LNMyS97X0m9mEwt90snXVHwYGWPSBZo5I+r2RrxaHJIzbZtO5IAGoKXSp
	h3kIoNjbW+hSMRtiL50G7J1rP3zOdDyFc19nXRhdXrB7KDgVSpbeNuI6efI5ZPMJA/2OztMLS3j
	CqGd6dy87B+H9ewHlvV2bdyDOBKuKrR9P5mCORVdXtAwUtD0Uk1/RhU/yd+Wfw4hTzc0Hjh8/K/
	MoGvT3MHUBVsvSa0iAbf9JvMB+/iGgOD0aj3c2ClkNsvbrwUD1vM2pJJwDxfoe+y6uvCMjQ4g8m
	m94QvWQHZLBN2SKUrVYNdSkto7lWfryh5qLUVnYei3cmpdMjkrCteYI5AFWMWNYkkuO4qZwwSgF
	kgrGALkHQCwkAcN7ThCegO0CCID/Fu5zeYliiKFrncTyLNq2x/WnzSs2sQRckLUooP0aaLSMLjM
	lV7uChYz7A4LkQ5KadMdegjYHGiAPIoAM8+uxvAM/H5FYsrHMrhl0rcOm/AQPwZfvHDprKd7fjg
	18Yr+WGNX05yr36g/JEBYbyf7fdLgjjTwCxPyl1Vqjgy4Iy0DZ9oOF6IeA==
X-Received: by 2002:a05:693c:88d4:10b0:387:4975:eb1a with SMTP id 5a478bee46e88-38749760472mr1082128eec.29.1796312362221;
        Thu, 03 Dec 2026 07:39:22 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm222168563eec.3.2026.12.03.07.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:21 -0800 (PST)
From: joonhoekim <26rote@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Joonhoe Kim <26rote@gmail.com>,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Fri,  4 Dec 2026 00:39:18 +0900
Message-ID: <20261203153918.141-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <sashiko-outbox-248100@kernel.org>
References: <20261203145953.1889-1-26rote@gmail.com> <20261203145953.1889-2-26rote@gmail.com> <sashiko-outbox-248100@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Joonhoe Kim <26rote@gmail.com>

On Thu, Dec 03, 2026 at 03:22:31PM +0000, sashiko-bot@kernel.org wrote:
> Does declaring arm,primecell-periphid here without a type or $ref fail
> dt_binding_check?

It does not: dt_binding_check for this schema and dtbs_check for the
Kaanapali boards pass, since the type comes from primecell.yaml. It
does allow the property on qcom,coresight-static-tpdm nodes, though.

> Either tpdm_datasets_setup() should read the dataset bits
> from adev->periphid, or inaccessible TPDM nodes should use status = "fail".

Agreed. v2 will mark the node status = "fail", as shikra.dtsi does for
its DCC TPDM, and drop this patch.
