Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114401;
	b=EfNBaGmt8qAWK76cJhTpuI6huQ9FFNxeNZ0UvON0Dh0BleqIYvnzp7v6Qqxk++eHXZNe
	 JVK5Y0ECPYGfSn6RcozvtfW5L5E4SWF4xe0uw17evg5s/37JVRsWd6pfTJgtu2fnTMsj1
	 7uuuh5mhwy9C37b8G2wj+xWKtjNgk2dl/csfU4fmo9ej6KFlFPj2YI+pSbvWJRn3emZQc
	 ibE+plgLfDV6fMWnLugqwLxv89wH+yv6+qXA0ZfIU02eAXPfQOi6MUs0MyFNuy4MUP5Sv
	 35wZ9V65Aso69I5XKpdaAULHYLOafrg7u/EfBV4iQIkVKoQU6QOuL7zKkwkK9+KVdEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
	b=YOUocCDHGWFoAHSa9ii+vZGx5epMJrZDnL+OpGwjiTdPOR3NGPVzwqdpY85kiXxpZcE/
	 2AxR0U5KM3d8gXu7f2oXVeCExorCl1H9vzBgiUz0DZbQGr5I/pQQvW9UP2AgR73V3eBEj
	 fPJ7F7FnW/fGIDdLIHLzm8XMCN1tWt6jVgTsjULBAGBYvY2v8jKULAnpq5eDcPmu8O1Vp
	 mFdssat+9KktyfXdDQlLxv783BfX1rCtVBubCLSCNWlSxuvqA5VojUsiciYq6B8zawnjh
	 4TCh6Cy/qdBci4/dkaldBnT/ujOOp0nTCBQ1BYbWMMl0F7DU39LGeuJpRAmcoufPKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ByWLIj7Y;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D51760A6F5B
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D51760A6F5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ByWLIj7Y
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso141076515e9.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114400; x=1796719200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
        b=ByWLIj7Y8pMlvGX05cIqbtdnzT5l+Y1qNB378ioSm9Md06nj9qjdyVNCHd0OKtjcpl
         uV7lrvHA3MovYkN3cs6/FBEXX32PZLv4qLT0H9KzTaSrLtMykNKHCnlh8f7Ugd0mvX3m
         9Odc62v0lDXdorq97hLKVPAd/JYqbfXcqJY/JbvjXMh5k0rwcFO+OGRQ+j+lIJQ7Bilz
         z1j+U9dwwKTsqjl9zafUis/HkpEL4YPAZvkBKuU8U6gIUKWpRiQvV1seVs9ZaVDzP0XJ
         wn9kxN91/9iku40FF5sEn+m98h6B8b/Owyr7HSPAVAhXmLnMPOXaCJ4TBIga8bHm+gUC
         bzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114400; x=1796719200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
        b=sqC7vfbUaEnzAjoF46gzV1l1J2o9j/UAvhmEAjsROCFx6SWRt02Em1u00Trktxir9G
         JFG8W9Ne/C2iXibxfia9Parz07Z0mxfIXNOmcYyeNyjtrTyYjB+v2C46gG18f17jx555
         G7B+qPVWVDTf9cbjyKpk49s5zQxEpDWmNlrxQu3Wmg8ESs1i8NFnEGx1UiA8u5/HJXT9
         BqaXAprlDSxmDnu/weeORd2/HZwFR9Gqttjep9doZb+W+ewp0JSXR9yMoH5VvRLmcLIk
         lB7lRiIRbismgCKOQd/MEInIn9w1JeHipoisXKMpWvzHuJ2TfoJTxNbjYQyNA2tfb253
         iarg==
X-Forwarded-Encrypted: i=1; AL+hErGqvTk5MQ/rqpALdmWhaP8hXZ57w6GVGhgbKk1G5goDNqsLVJv61QpnnLcc32UkUFECD2lbqbSlrydK@vger.kernel.org
X-Gm-Message-State: APuU4Z/912fhMLSaa7+eG4zMNtw15je4gsMxxsFVzz0382wzdiJCeKp3
	zb/4qgun0WnFwmux8AXfwPHnVq9bOwf8YWWdfFM0Fqj+qwB3lUJCvoAniFUeKvkuecc=
X-Gm-Gg: AZFdTZdFtF0osnumfaU+6tAwsy683p6ogwMlXjKfMyhG/2JiFa0mYIRiJcAJE9I0bSP
	ggYHhC4dyBmf2Msj6ZCCG/xzkKiGUDIk7fQf/NSFGUoM5uP/ztlT8n5PKJEuSeOKosQnN2eMqSE
	eqT44ByhFA5NdMDFNUETP7p1mOncP6xeoxHPL2kzLXNn+I0YSd0VkeWytJsBWowVfAvaefjwYpz
	NNy/yrYYSnIwpby/prdFp+s22w3Z4RUCOXSh4P4HY+YCNsh+z9zHloun8BdMGrKZGraiL3yamwF
	QVAkhHUTymNn0shmTBslOXh+k4pLp3V5QNe7L9LaAHfpU9mjtJZVHbBp1oKaBFL3RkDtWSAvgyz
	LOBGbR5nE4kHvUFMytZLG7WhlX9WZSSBaUeZcvpHUS23xn+4f7JzG5qcrwRqSBdJEixyuPTvW5s
	oIPfiWnLYbbAAxYF5rwQrziXuilxrra3Y1RINim9zu1XKoEY4SiTmmiq2/7t9iV36fMcaRiPqri
	KwMX7jT4xZox6lGzwc6DHju/jloWWhW26MEkGJJgfeTzkZ2Ffo1QjnRleLcHbFl46aZ9JXrA3Nk
	PZXMuSwF3guih9977AiyCuMaEuMaLDPxA+6SMybjzIzcwVelq8A0HC0jdpmygx6qgtBTwbDTrqK
	RBcBoADMztWpd/mTTot4dPYbuUehkUaXRA381i3XfRi1dpErGeR4oaVn24lHCYLiGeZa+5fRwuG
	yvcRbY76c6x9maojk8TSSCDj5b3TYK/TLvdkm2f5jPyWs8G+NKuK7y5UWHAwL3BbMVug==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bb88813444mr829296685e9.27.1796114399433;
        Tue, 01 Dec 2026 00:39:59 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm236328035e9.2.2026.12.01.00.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:59 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 12/12] MAINTAINERS: add myself for the cw1200 driver
Date: Tue,  1 Dec 2026 09:39:48 +0100
Message-ID: <20261201083948.2283803-13-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

The driver has been orphaned. I am adding XR819 support to it and can
look after fixes, so take it over as Odd Fixes.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e7b5f6beba4..3ee6e717bfc2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7209,8 +7209,9 @@ S:	Maintained
 F:	Documentation/process/cve.rst
 
 CW1200 WLAN driver
-S:	Orphan
+M:	Arthur Heymans <arthur@aheymans.xyz>
 L:	linux-wireless@vger.kernel.org
+S:	Odd Fixes
 F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
-- 
2.56.0

