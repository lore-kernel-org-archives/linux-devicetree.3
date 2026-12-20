Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808403;
	b=Vc5vHkfS/QUxcFLXNRUo8DKVIPlrQwCMRMBdfpAE4zFWFk/LXF/B7iz5hSr1I7qgvSDC
	 FQnob3seJDaJxlUBmYvrbInmM8sj39u+8iZjp89ZRfAW0WLXPIeA46KJQrogwErVXySuR
	 9Zavarc7PMeTDK4K2QU+T79oqqFyHVXxdGnTskZPRU3vId9F63kzuV/e8kynDt5PT67lB
	 UWtn8KcvEBZznIKlSnNGuSmD5JuZowq9BCIiDLq8GhyLO9Ya+kqfUgw7OU44zWTBMBp2c
	 ICwUBEYa95PuPemzKR0pIqSUcnkg28cEGWdiklaU4KNY5TPlsSClJd/YzaCi2gu0TrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
	b=Hkwm5yz+YaE/yeApCvW+kJ8Zt/xvWqCrLkAHfZYu00wjmIDRtypYeIjjFxGaiQSKvo6p
	 b7N0YtYJ5pTA+Mkqlfp5b4SwAZtZ60u7lUyAL643XDcvQBg9MXo5lrWvRWR7ildo5Idjw
	 KN8Vnes9X/7c2Dzya6rkgiXi7n6o/7y0vMkb1VapCxrwRHnd97voHJtooIMjKTRCzaAXa
	 /Bg4ku9a4kNfU2Rv/GCrp3MR9+VPypMIUvbQ46JizFA3iF12Rd6aHkGC/SwR/P6I9kyFo
	 0/87dHnZ6ucI01Zof6adYKdIvvHKfGoOlsbr1OvDgeSalW07wvL3j0ER2keBk+m57TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buaFhNSQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A2060A2637
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A2060A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buaFhNSQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1646094f8f.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808400; x=1798413200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=buaFhNSQriixSsFkoNvsZJc2F61OZ728Zu/gGCg10XdZ9nf9xQHrM34f5VOGXAyM4V
         losxBNvlXciH0qsnDQdEzY9na4L5WRnkmDPpIuvzgo6QNmmwwReqbACX6zyATK7rMsPV
         PSc+PZlKrpmDSgu4FvGp5anI9qh1PuZaloHUaJOhGIsBndBaAa51aQzOtfONKj/I4XVU
         MgJuE1P0L7nOUPajsTwZ5L0tz76lPEOrVWQN9OFFVtuJvJe4PEbyM+YR1CjsYXmRGpgx
         u1FoiQ1K+dWu3KdEv7SoZUlTMhUoIQOAfZL11fsavMRS+1rU34fR5FGDccpxG7xEMOqK
         /ScA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808400; x=1798413200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=rzYZrAPex3j+/tX0NIWK4l+V9p+YcHIgQ/d21z6e3erCL+03jyUps9XhL73u1oOZ4e
         JZNGzmAeUhAN/i+ZEr77I/Wl7YU+Y5krzXs/M+Y3eWWAwug2V6FpcSuEIjZN9VcFJsQC
         eHvoUzziWtBL0eMrfcGcV0sM9o8eqMz2Po+3w2ZxdJ8VLdMOUjVEt3Q467XrO8rRBXjf
         mEiejd5MnAu+gzupJNs9oK2X3tlnLKJyibagJk631S7NRtDWlS0moVuDDKHpZvraKUaQ
         M0Xlka+49gNXhKWncbFfClNR2h05lW3G6aQl/LE6DBeI/5hbVNIdfNxTm9NxVfR/1TUG
         s0Uw==
X-Forwarded-Encrypted: i=1; AL+hErFIg6T1ANTEfyCOGtj9wOOjvvdCZeLmvJ24/dNrbWXeOj+jz6AUC2BF6hQDBIESXqyzYCOKrXIlDUU+@vger.kernel.org
X-Gm-Message-State: AB4q+uGiZ6Ytvc1vZQX0GM2dq2vNuZoSvbIHKq7ArlgJfEmGoWSpEMvo
	oiUlMb7AX251PfJOpkA1aJEHPXIy7/JRmEScZFSri3/pLf4EFxIfxcJA
X-Gm-Gg: AZFdTZcT3w4YrEXNZOmGmvlzTw120w/0ZqkETgM5iKqaZjIHuXCkGJ/3WP+Yr4jCW+Q
	YRWVxGFmu3xtlw8tAAT1+CkkmwU5qT4/ip2XNy5y+crA7oF0iYdrJH/RExw2SGOagaFO9mT3hzL
	/dl3JjCuxYv0Qx/7c9Js4TIj2iUvdIPPoUz7JjitpAEBWPZiWMyW28ZMEAz20kNk/pSg5gdw8Ni
	LaD3R/1eC3mR4QjfdpV7GJ8VfZbZ+X0n8w0/VNfS+Ta4DsKKDDPMhZGGNp+OPTYH8q42A4L4KfE
	RaXc5AEnG7+8zqJ6g8dZBXc54uCvj8HgvB2mExTb7wd3UjBwkZpV1gAPFV4neDDwlTuuFyFBVmT
	AxXoeCoguz1AdR2iITSAHqCSYxH5bNfxoGFl8XZUZJNNdJVXetwr8ntlRk3u+G1GFb0YqGiWyDf
	wL8MdiWuJW77DYmqy1KjE/SMjeOpQ2QAaijqnLpXikXXhomqnkao/QiioDJ7AJ/+PmY26ngWvQH
	VAkGXqwoniLZLE1fj8v/6h1FWyyICDavCnyVLeS6QtKemiYAAlGcuYl/RgHyMGPJS2Hit4HfX6e
	B32u8RKxDXpbtg0rwotp0qqT2fqaXX2+4eb0S8v+0XpvFh3ofulawz8otnGMkd+QCcjHjxJ1g8y
	1E804yf/fUAIa37bB/Xeu/JFp
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr1824001f8f.11.1797808400467;
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 00:13:07 +0100
Message-Id: <20261220231308.40951-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before.  Note that if the
returned error is -ERESTARTSYS (drm_gem_lock_reservations() inside
rocket_job_push() can return it on a pending signal), the syscall
layer restarts the ioctl with unchanged parameters and the queued jobs
are replayed; fully avoiding that needs a two-phase submit (prepare
and lock the whole batch before pushing any job, as panthor does),
which is left as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 851166af4..3b66bd1a2 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -732,8 +732,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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

