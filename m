Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331428;
	b=g0LBUwu7CT+qzD8JCyoOcDrk6e8xT2IsyNpU+FgrgqPrgf2pT3gMRHAXF+G34sR9xFUr
	 0SetiRPsrFiHj5Oaq+j+/krmM8zGgNBceIJCxE3e063pVtnG5ZXC3gxEWCV2ygTWxSYU5
	 f1lIkf1WF1KSI+FPhbxay1JTOBtJxrgI8DeOpZe+5xGJI8TF5+D0E/oBU5PStynDEjquV
	 gSmUTiwQs+geaUXtWfZvHk72mbjMDX6KMKt/zfXXCCaSJbwLHjlfWDOYdfp/llGq55T31
	 VT7qJhsnpFBfSirj4gAEI+J0mWwZ/xWdw48pST5DETN24X+Rp3EMEg5Iu8bfEQipBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
	b=r/PyGQQ+ujfe9BqrHIjK3w84zmwfDo7nxRll040DvRaldmK3QkyJgQBOu++E6WYnPafv
	 V3xVlEdfPxX/hPgOlZfnffqOZ+oDtsw5RQRoNKOKTCL5auEVYJfcB00LVzHv+Qcn38ZX+
	 d6C3CM1S+o/+hvw7i0BM8/wZlytaMv4c/1WSXdeOBA9mIGdGXXrhOlcUIK9TGRb/Wc7Qe
	 kScYlPvVQ1sG/QS6bk2k8Rv2HYByYYBEH0aZm51ufX9bOxm9imn+0TDryyu4XgozyaYTx
	 rvH8mmdVZPXcG3tYrkrHmofNwxIkoLTHcvdXW3GEny0cgzx0tcmcuwjWSWKDG8UDm8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+qBkgZz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A074660A262B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A074660A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+qBkgZz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so447724f8f.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331425; x=1797936225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
        b=D+qBkgZz1Po4bQ4l0dI4kVw+/lcgZ9jxw0SzPuDmcTcRe12DWE7SH/4XALb0F+FIh5
         I3qxAu+m3l2bd3U7/dDAEtCFU5B8ByJmOeY6nUZ0wOKHlAa1Qd7W6R0YEsYdlx7UoG9w
         EyXPglMHjTfasGg2M8X1qVQEWMwo3C6NmlHtP1zX3eXgYDTuKMkitQju68AGMStBR6Xd
         CYCWlhiK1VZexJOAUO8H6az/ryWSuJIdzNGkfwWrsUPon9SfBA5rkvVwRw1P6r1Yr92q
         L6rzcedzRzJeUCbma11WmQpiJ0H6IdF+zdvc6VKZjQvtSm8YBkqxuHf+dlTMEgHN7WZU
         clcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331425; x=1797936225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
        b=JXK+V2w6X+mvJ5c+nDUJY+rN7IoSqzCCxmPo08O7icytiD3tXZydcwgbsBuW3oi0cn
         Gj1eTXwMTeBd5xi2Q39trSM4QJEoYLlyhlVOhW1YDDNBGeXoZWlfNUSzmMTUHH6jY5+a
         bnRdYo670b0ACeARh6hlo3Rbm0PXmK2PIn4jRDNqt4ZdiPMjzo0EocS/FTj4hhJlCoWS
         azupHAPcYebJfvs8mwxhRx1h8D2UxUjPRt3+nyV01rKeX/zn1Nqf4AaIMGalcbE/hoXC
         WuhmrQ5syrOVuSjLTJmoAqqtqS5o5XQ4jwSuyjmr0d2BAuDvqLfNgMOegtY0T1ouDVtb
         WABw==
X-Forwarded-Encrypted: i=1; AL+hErGe1axD1/OftMEK6e+tfXE/80IFgSno0w2L53SAAzyKmlY+YZ/lV0W7y3ah8YcmP43EkruE3xrMCqYx@vger.kernel.org
X-Gm-Message-State: APuU4Z8fG2/dwuytfPXTcSZRTxxTq2TNMi7A5T2uAB7X6NhNkrCURMOF
	9xvazLUwhuYCV8i5Cx4xhz9xm8D2NIsIofBccIbJGoOXfedHsu9I10Pq
X-Gm-Gg: AZFdTZdUyoi5A05i/pq48WrGJzaiP0VZ8JNSfm/XoWRSpaYKdcJfRf+jlfmnzwAfh6v
	J9LgaaCeR+sQm8L0ePxth8KElDObzOMqTCuET8x6tSCawfr6pIDfROeSsi2OgHnxwHhE8bLtTT0
	3OAuewHura0YBCb5lCGaKgjEORiFfm8zeDpt9Eh5zsA2jMTxM8ZpiVBbNByg2GPGoU3E4FdgNgz
	QLuC5fd5a3Nc5mUUEQ/bWlpOPzUN841Hl1hQsS4kf+4a0PwVYtCB1uiaKzG7lszPzOnUnf76oam
	6argaoYNvIHCW8Ridcgnwh1N1KOHIxkEDc95phrE1uxP0epO2hWqcciQdwNjSLSF4WJhE2MCrT+
	3mClOU1HjksYRmni+TGqou1ZPL6MVYQ2PJq+kw4YK7H7jiUGRT8AuQ+MWMUBJapo4IC6ACjP5Cj
	BFcrAqAZdv0xid4l75maHtnojC8KU/Cga4oFDPWx7fZGnr0gwrc0239kBGqpCSyISq01eiINVaI
	Snesx2z8+oq4oyA/LQYmazwXNM+NLCxNGJaF9yqwntB3aR3BIKFspxh9A1oQ2SV/NhG/ZnTRKiQ
	pM393heEinohH41dGNxgV92s8xj4/y1b1bQ25qasTtUCP9zsE6jqn/MYf66KaPPZnu1sSXnmSvE
	H
X-Received: by 2002:a05:600c:8b63:b0:4bd:8449:7900 with SMTP id 5b1f17b1804b1-4bd8c4fbe29mr28732495e9.35.1797331425053;
        Tue, 15 Dec 2026 02:43:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:44 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 15/15] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 15 Dec 2026 11:43:32 +0100
Message-Id: <20261215104332.1959585-16-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Jiaxing Hu <gahing@gahingwoo.com>

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error. Jobs before it
have been queued already, as before.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8c4d04880..40121f29e 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -719,8 +719,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5

