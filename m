Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343992;
	b=ZguKsnNi+N0ynZTsL9UZPLGvWV+T5ohmj2+M+/GjmCrf0dRrfV4nVyWoMVU87+eTdl+l
	 1pLD0bOsna/VvJ9KcIPiAVEVfNIlBo8d70DahGAvTixX5sFKYlqrFHuezWn2iUHGn61yn
	 2JhBHoql7/AdKJBWmaVnG4zwIck3HK061rr9JEWuOXOkQFtoEJfcsdlcRfU0aZUUx2RJw
	 zIlJVZ9XFDWeHRGwo14XtS8TuY6rLdqwt319TFLjO4vU1BRcXOWcyfk65vhDtmjVLrEIB
	 qkCVrn9BCpNlcJRWtGK2xj9ZXBsZVz2UnRcHhVPj/6GVCpGhdnWGa5ue3l5CgHqVvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
	b=nHDm93WXg6HrYthLWfWqorYhKszECMR5A9gqS5vtpO/cGyBzeDHBrjI88Dnbx86wsg8z
	 RIt/de1wTvxUL+V59U0hCFJmR+YUAQfG4c5k1kFCOnm+NzIkUm19zzuGgdmIp48cZAVb9
	 9WHH6wztPjAXTgl1+NeJRhqRKk8IkY4ETw3TdPP/2yCcR60xRXB2sJ77DtTtlYKXIUrTQ
	 mAc6C3M5KVp4IotZKojSC77LHVnviYZeCanlbFLKZcSw1PSZbVu+QyObZbcNojs4Ge1FV
	 H5zcCDeTMAVwa68iEdXFkHlAxRzKrqqeewecZDq8orMfFjTfqCZWQht+aG6BPmCitAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oettCebm;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24F8606A332
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24F8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oettCebm
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so483726b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343991; x=1797948791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=oettCebm7l6rgWJeMdTulWuk0FEFrmz3WdNxodE9y2at2S2z8+FAYX0ybRQaByvJRH
         See+brFsfkHcrUrYiaJZn9il6kNawiPdVKXFBKb1XJx6xM6xxkDhzmT9yRifBHemq6q9
         JEjB9LfGKF9OKkt1IELMPExZaLGGiKfYu+Mm2EtKi94hL7I9XFn5TTAfl84eOI/pG24o
         4ap1VgsPu7g6uf5KcBFkNWVwhNQeu+Y7GTMh2IoCw6uGQOZyE3fZGYwsqCK9CGvGX9fm
         pyxGKKTROuukEzD9l0Rc0DCZjNPEy53ZOCsqK8MhpHPzuyRvyErqIQM7ztlBNBEoHhYy
         tmuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343991; x=1797948791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=ZiQG3aLT48NZpmp4eEROOSdslqfqfusZVevYy8nJg7iI6x4O4fXuL9G4p2KHfdE63f
         qwrZPXwNVyuhJIshWnsLX/K1EU9KYMF5qc6t33vTUkL/z1tLeV9H1duU9Ys8dMeQAhU6
         T6e3ybk2uDKgJqqc6TZ4Rkj6SEeW0+aASLWkYVt2s71t56e9klwZuJuXTn9N+eaw4VTz
         eP3UbNWGZjQ8uK1q0M9zC5uPAbK9YTo1RwddS6jrahAvjxTPGpNAmWFseJx0xf9669Nx
         Zk6IT4uVSLeV+BWpOQVkNKPGcdp6UUdogp0EhuXyHXjZHcorMMXxRwpuRmMvcSUkWlgQ
         ck9A==
X-Forwarded-Encrypted: i=1; AL+hErFzVTMFITx+QxPgeXZPZjfIrsbFZ8uLbmo36WOST0oszaDAgRzDBfhgt2L8DANtjoLJ5SSfv0l2agJF@vger.kernel.org
X-Gm-Message-State: AB4q+uGcx0xwANN2tuf1C+9IIZ+v2tUGSX16Fr7dKRKKz/yz2BP6jhr/
	VmQl/d5r337dalNsN7NLbM2T99nJTtF+J7Lwx1qeb9K/ema7d7+ZuZa0
X-Gm-Gg: AZFdTZet5KjGE14/IaeDaCqpEUMqdZ0Qy5bQIm9977BmbvA7QprKfd1Psl5/ouchEg3
	Mw3yD1B4Et751RGwRD7keEccfYhTVxWVnqVVNhPHq5EjWcMVw0OpaAwaDBbv+iiFdRUMh+VsRXT
	LYuM90b2AAdKl9/gt1tULmXym4TbnZWAtEaCeOWD9XKCRfVQR2IwrB+D3YjNmM4BbCIGTIr+KHD
	zDXn9Sw5mEK2PmXtBmN/aoLb0ZC42pIRj8cqug6NceD3SPX/JfgeZiR/X+SKaFHDVYgn+55o9rc
	XobdBgQT/CpmzpPpQJjcBo7gRSWh9Kn9Fben4Kyf1DgsKj8j/QgP3RPxn4dqRRpnqK4Vyx2BN/b
	AYYbQO/CzG63rdxe/WINa6qI3d7AzpSpdNuYFIswm3Jku2QKhV6S9TLfZ6lePc68asZw79757kl
	zvHifNCvKcxhNhw+EVXlL8ZumSAWEpz5LfPMuT1OMG7l5uaQde6V/Ho9AVcqoG+U8ydR8WalcfP
	W63NB5mGNBiEXzz5eaCjCtg7k1yrw6Dkq9pbHqqXuaVg33nQtkz4hdsDH69VfQNNWEN2PVwUvP0
	Lb96ZN/5YPCeuMVD1z+POj65EFyd64zvVxiqulUfvOBS3gsosud79E4Ou6Zf3ChhWuLKUmqt4TY
	HfQ==
X-Received: by 2002:a17:90b:1c12:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b8ea01a38fmr8525893a91.50.1797343991039;
        Tue, 15 Dec 2026 06:13:11 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:10 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:09 +0800
Message-ID: <20261215141210.617139-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index f45c14970332..8a0477244789 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -372,11 +372,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
