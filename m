Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408717;
	b=BOr+yuHJjBgodaFl3U1hTge/vSFGIOTGVQ+5GNtjGtOH7rSjU+tslseEU9JdT/MKLgAH
	 QtRsw1JrumIy3WmU7VWMNrbr9j7F4fFqzo3g9vRNA1YKuCQ5eG3pQCZgAWUd+o13jpPY0
	 oSLFwuMBcw546xOZb6R52V5tXgJWhYoxL5KWt36u1YTai7s+NuYzrtK5T1WVeBQRRSGcG
	 ggHHWUxEaOa6DaHTgE2NPFzIGtwLPwtj7Ig7YcZcJWkoTRtU0Yv7QDWeYAHiOwuFd/EIc
	 kVGAETjZhSZQx4r9P4R+f4j86c7vJHoEmt9fbC2kEMh2idCduRiShbEu3i7OJ4U3uiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W3cvSpKT4oZrko7jgMqOU4M2cX5z9FLTG2lAYIjFdUM=;
	b=VDLlNtYsw5rP2xfDHglqiOOPUIczea6uN1I8K7F+xMRQH/xWqVw2tifqe5T7HLm/CYOw
	 TRk61it712Naahg/bX7FO1Yu6pU+NVlmRtzyJEH1Ag8yZdHSwooObmDDNHY81YzD+rIaF
	 w2K3Mv0EwMoOY322tX8z4rnJpiUkJULoEP92NmUxmQRcor1pX1rA198Z71MUSMFlSh056
	 EqkKXWk720HpPh03fGHakNQynvYsu4NrzCTeJPC7i7NWahaPsEjtGrfwXjJwEmvdPlXhY
	 pW0x4wxoYMY7CLnKky9tBVCYXyesPQYvxCGeyj0CX7CM/0av6su9XE8zeRzbV1TAHsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abvSzmWk;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF329606A697
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF329606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abvSzmWk
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so535592f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408715; x=1798013515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3cvSpKT4oZrko7jgMqOU4M2cX5z9FLTG2lAYIjFdUM=;
        b=abvSzmWkgXGzUpv8qlmI7ccHEikMl9sSw5wO7uWNfSkGzWjfFxIZQr3qfULK//rchw
         OqjivoWnKqpk7SCmbTJGfX4Vfg5PHoUFJxbLRpgmGxv8XZK5WC4Yhwk5O8fXXhhlBUyV
         ffikVnz/KFgnO9yWEViOK8mx2OqoLpNDIpzvgMcvaRT5X02H15u8Dwf7+ZB4eXLPw6hy
         aj8UHv1F6mRog/MWCG2VLYp0twFTjZdrNDiGuxLZ6r9IgZHCjhI100YB9qX7883IImF5
         ZLtjzlKEJ9tGK+LEdPabN9aqsuXVfvdFOMjF7vSUQm0Yg6vy0Oz5n20SoSR/X/JuqwAr
         ffnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408715; x=1798013515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3cvSpKT4oZrko7jgMqOU4M2cX5z9FLTG2lAYIjFdUM=;
        b=kvRlS16jLbjcKCKR4mFIxqj+QsLMiw8z47RpXuIbQTFPRra3YQgwLahsJZPOX3kOwl
         3VyOMW5PNG9gA7zSZXRN/pXt9RU8YWW5HX9fgywkeGpqLxDO8rAPh0LFAivrz/ARgmSq
         Q36L3V6j1rj+sbv5vkgcivcVwgAtNATXC6RkTnMxUmPpMrHRwlJwdxDgF5mytW1d8NjP
         roYcMfTUdBrJlKoxbehOwkCgavu1fVt28NF1UlQonj/pBrZL6ZzD6nXTMdZY9pZ42i7P
         22KGrzuWg0mAfFs/nxjt1ibehIMT4aBHNRmTKfZPDRaSBTecaHcssS9Xb4XHjWpZMKyJ
         JNyg==
X-Forwarded-Encrypted: i=1; AL+hErEG8ZgegfBEq5DHxtrc4dihv44zZGV51ac0YIfDGjtA3gi+nkKcWUcZuHyBw5Rd3hXml8+hi70C0p71@vger.kernel.org
X-Gm-Message-State: AB4q+uEO0cpq9f/lonU6mvyd4XrzAlR6e5IO7p5iJO2zb9sMCT1X5dfS
	7Mvg2/xYHoRIsZ20jv5q+DsC3twcKcIGt5so7dDPUhCIRgAhw5NprSpf
X-Gm-Gg: AZFdTZenXcXdyDlWvM4ev6UUK6EefUEcjDGZA2bnIH4+Xy/gVCfJTS8UpATy+aU7Jv9
	q5HOtNmit8MaRgcREsAQxdZn2IQc1v1RGmrcbRQj1CAIya9roGQRehzlNBM2G76apZke7Sqo/o9
	kUn9eNM3aqoP4+9EtYJtsrPwDw8MdDQpQrgTh7us0dOTVwLGa3szT/XObu+kzfhSfeBZUgTHqET
	COZ0tYiPc8SFyI+T8qRifAnK1lykXxtT/VDV1x9h0bQQaD67el8AN982RfSClBc424l9ackQ/eV
	N/eehLFT2+oiN/1MuXVQvy1rk7BIbG2kIO2gC4QtvzbKMlfveHiRw9sncZLzoQvZalHo3WJR0kU
	B7mZ0BuKwiv9PBTQQPQ4XfTsNcAbNtu0tUKz4cgVmoQatPy25qcrpv4VyrHs1IkYqPfzcG6UGlk
	FerB8bNhd+Z8OmJ92lyiTkLzKBWNKwKtVlVyaskgoUumG2aBsZnUWXPVdk34H3ElccpfyiQYVrL
	TI6/zWYmSsRXMwC4XiWw/2waQyFQCs62SE726qlgUJM1ENsqycGGIGcuToFYS5mbkntR9xnUbSl
	bSVjS3nF66cukuNEN4eHgZagrr2HCR2eksKbsN06CQF1mXZWQj/bYyZMFjVhVcJH8X0YZFOhYW8
	r1QCnXZaG/mu2cqavLBLA
X-Received: by 2002:a05:6000:4a04:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4ea800fdc18mr2539945f8f.55.1797408715191;
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Wed, 16 Dec 2026 09:11:42 +0100
Message-Id: <20261216081143.2332759-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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
have been queued already, as before; the ioctl returns the real error
(not -ERESTARTSYS), so it is not restarted and replayed.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 464c5768f..8e2fd9452 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -728,8 +728,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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

