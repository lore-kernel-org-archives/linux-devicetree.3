Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383124;
	b=1MGf+kL8Wk8Sdfq57UwEf3VpYJZ1tt1+KXHNjD3xMDqcL15E1JklMOQ/dqosjW/g6Yfl
	 asG/N/Zy3koGkWZIT+nCTFmHe8RLa5C025P4MNZFX7fC2RQwAwyrX0/DFFIyvVUuzL4Uq
	 PVHLyb5JUB3d/nwDMbtJCG6j8kLXBoUo7MaFDmMWuf9EXm/MM03sczuZ02SSCALCrs2dI
	 OY/2V1aEQZM9HjziWblHiGSPdgTelviJrDlAIuFz9fBaRn2FejYbiID8c8pIfxRrBODJK
	 fB4Saa2ebsied1V1gHzhCdwRjDrFJKUfE+wMh7PaKDvqu+N/VNtE23cuOW7W1gW3nhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=md1filhjgApYpc2A8WwBCo+eMJx7yRDlNuR0Q0EHpiY=;
	b=aEjUScrncz8s6K+qEtdtKkCPsjRf9tM1QLmUn4QybnHDzunzu1GUPkYIHWVvMd+677OO
	 TbFDtStg2EQLbTbW7TcTzFfHUOSxKRWBsN+F4heKPPDg4or25fcekGJ+6lqDjU1uPNwR3
	 K1JXFITESUS3ozwbZEjn2QLpSjYtqgWv97dVc90ARbHoMfzM/LSpUdmMQW4iG5s04PFt5
	 kz/QGM8BbxHGVFJdFXnGyGRYrxpODgSPNd0PsYYoLrXxJtkCntDEP245EFaFLTnkfLs84
	 PgfPAJ98njJ1Oj+RqrTCppydnOuHtef39Lbed/Z2KP2UO0H0djv212/Nr2TaIaBfoLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQt8dCVf;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4BD606A69D
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4BD606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQt8dCVf
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9264bb8f4d1so35220376d6.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383123; x=1798987923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=md1filhjgApYpc2A8WwBCo+eMJx7yRDlNuR0Q0EHpiY=;
        b=EQt8dCVfEdRwQAoVS1xmok4NZ8qXTjTCCB/GOKrat4Lu0bAhdgPtBDEtlKM8lKK0aL
         4uV9M1LSmgvlkMMx56zf/1nGPrgzE3MCW2X/2BpyUhGjalFG5qxK8P/JSyfDCLnxjB60
         xEgNwgg2ImXIM7k51EZ9YOZ0egI1SYMlOMOco9K5RZOMGQH2e8xmjTzlQAnJ2XBLQD1M
         TaODZV9zeIm+bmsKY8WYQW82lSVmp080PkGYKuW/PjdQh35Tl7WYp8npW8e83W8vpayQ
         ciaXVdkFPyiy6+aVPccV+PZrb2jTfQpe8DuK3xToXaHnF7Yi3lDOlbNrEpCcGGMcJe7i
         oTyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383123; x=1798987923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=md1filhjgApYpc2A8WwBCo+eMJx7yRDlNuR0Q0EHpiY=;
        b=crV/w6n4bDSXW/84SRMVBaNFWt8q6PBtK1Sj+/Yz1T6NfWgYqcBhwym/tyw2vqV3H4
         CkJr7bQK2xInBLnhh+wwWgFUYEKPvArkbu6QaDu95jwWUum8GtWyLslhsevzDG4+H3Ys
         I8CtsUnbXmy7ZK9PtRYkJ6n5uoJXHFfrnHYzVRr5YQY92lraPJ6BCNrUGQugAkouqxMA
         Udhr1MxxHjt9XiN+Ak9G8jPhM+iLobYnZ17uMCixG4/N/SfJKj18DpzX9SUePyDUM5LR
         roobBoi4P0j9qKAfWvlSoQVHWIftKhGEziqNSHZhCaldsSlwUGPMx+ty1hK6zfyuM8PU
         VNrA==
X-Gm-Message-State: AB4q+uFYWhJTo5poHZnwCOdTbOjTr0KQhu1oasvG51+Vji4xX5WkBCZn
	/bba0SAId5SA6oUrf2gghxA9DY+t7T+b0ZAczn3KykUqtaX0md2jlNS2
X-Gm-Gg: AZFdTZdW/PQhcrBicD3ZlivPIRdxVnXCNKnkgHJPyL20v5T+3WyQMeycFbFFy26Wqim
	xY2BxpC5YA/XF0jEpBaC/hGxvGNs12HhLzhDjfA/FPit5A1QRvVYamGwm/C8wmv2uPlHRCF1zUu
	E4SZxj8g35/qG6druWid0Yl90gxkt1/Wh1NvELcZIkJXkJVquDdBcCq18i6zifZ50YiQB5xMIWh
	UOcSAVj2hPKHJyZRIJ5V+zzUk2Rj38kDLLRTmYDoPWqoiTxJ123VPIqb7mScmTtadlTZT4AWMEc
	Mx/Zx2fIMlQrT8kJoVXhuMjNGGjNHWN87tvt/Q8tx3wAzd0phRjimtH6mmyW0ayaQoJedq63F/g
	aw+UmIdhTB0w+u7FiubbT3FA3YuvoFdQMMmPgvkBrTjj9Xm+coZeOMXYDM1LEPFAF7P/B3NVpun
	Bb3v22uEcGXlAoYe7aCjEl0nMJWLV7/9oo4L610hFKehzoYFF4uf0SOlTvPZDbv9X11/GIoTLg8
	WF9655/cRuUK6u/3oXP8ivHxrOys4tqBk4Bm58IcbzrDtDphUe4eZyYwI1GSaDQOR6ZKtsKRyHC
	IJztsAX0QhNDSPSsmdxQtczyl5f+UT19VS8B9+MoqkRkzgU3s3Rg/n1ap3AMxsgSd01rWP+Zg/K
	i4N+7OFOulKRjbqhAO0/pK0cWXvBLP8h3ytWmwTbwaFW8JS0ezDFtXUEyCysttqgjIgpotJZD
X-Received: by 2002:ad4:5745:0:b0:924:7532:3667 with SMTP id 6a1803df08f44-9249fe0bbfdmr327107536d6.58.1798383122812;
        Sun, 27 Dec 2026 06:52:02 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.52.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:52:02 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 6/6] of: unittest: Test of_update_property() on detached node
Date: Sun, 27 Dec 2026 09:51:55 -0500
Message-ID: <20261227145155.70808-7-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

No test case updates a property of a node that is not attached.

Add one: attach a node, add a property to it, detach the node and
update the property. The test checks that the update succeeds and that
the node has the new value.

It also exercises the sysfs side of the update. If
__of_update_property_sysfs() does not check that the node is attached,
kernfs warns and the name of the property's sysfs file is freed twice,
which a KASAN or slub_debug build reports when this test runs.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/unittest.c | 54 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index b552a95fd..ab1a17ca9 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -1036,6 +1036,59 @@ static void __init of_unittest_changeset(void)
 #endif
 }
 
+static void __init of_unittest_update_detached(void)
+{
+#ifdef CONFIG_OF_DYNAMIC
+	struct property padd = { .name = "prop", .length = 4, .value = "old" };
+	struct property pupdate = { .name = "prop", .length = 4, .value = "new" };
+	struct property *ppadd, *ppupdate;
+	struct device_node *parent, *np;
+	const char *propstr = NULL;
+	int ret;
+
+	parent = of_find_node_by_path("/testcase-data/changeset");
+	np = __of_node_dup(NULL, "update-detached");
+	ppadd = __of_prop_dup(&padd, GFP_KERNEL);
+	ppupdate = __of_prop_dup(&pupdate, GFP_KERNEL);
+	if (!parent || !np || !ppadd || !ppupdate) {
+		unittest(0, "testcase setup failure\n");
+		goto out;
+	}
+
+	np->parent = parent;
+	ret = of_attach_node(np);
+	if (unittest(!ret, "fail attach node\n"))
+		goto out;
+
+	ret = of_add_property(np, ppadd);
+	unittest(!ret, "fail add prop\n");
+	if (ret)
+		__of_prop_free(ppadd);
+	ppadd = NULL;
+
+	ret = of_detach_node(np);
+	unittest(!ret, "fail detach node\n");
+
+	ret = of_update_property(np, ppupdate);
+	unittest(!ret, "fail update prop of detached node\n");
+	if (ret)
+		__of_prop_free(ppupdate);
+	ppupdate = NULL;
+
+	ret = of_property_read_string(np, "prop", &propstr);
+	unittest(!ret && !strcmp(propstr, "new"),
+		 "detached node does not have the updated prop\n");
+
+out:
+	if (ppadd)
+		__of_prop_free(ppadd);
+	if (ppupdate)
+		__of_prop_free(ppupdate);
+	of_node_put(np);
+	of_node_put(parent);
+#endif
+}
+
 static void __init __maybe_unused changeset_check_string(struct device_node *np,
 							 const char *prop_name,
 							 const char *expected_str)
@@ -4565,6 +4618,7 @@ static int __init of_unittest(void)
 	of_unittest_property_string();
 	of_unittest_property_copy();
 	of_unittest_changeset();
+	of_unittest_update_detached();
 	of_unittest_changeset_prop();
 	of_unittest_parse_interrupts();
 	of_unittest_parse_interrupts_extended();
-- 
2.47.3

