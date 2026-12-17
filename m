Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466671;
	b=PXFh+CdgVBU2wMB4hAjGazzBh31mGGfXZiXZrNOf0cF3VEklgIDj0+PQGRbz+i4zaOHO
	 lCDkxC9jT+v3DhyQpPYwaTeI8Jw36AV0k5v0zY9H1ubjcokWLHomXocjLy9JLitzf3etR
	 ETFVm4MUG8qnVhLxubwJ0P1m0zorzy8z3B1R0wD9YZ2DnkcLpsQVN+rsoOC5MYrfHCeGA
	 SF5h663teideQWLn4C8nTLom5Ze0c5EkBAVP+e5sLPznWDyo3Dt6gFRbbw7yVEL2NjP5h
	 DedalzV6/z5PgoMOvfoQ5bwOuxhLuUXsy1+M3F484k2uYwCMOjEt8UfpQRARFW4gttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
	b=Y1McwtgoJ7pBzdL0BwDKBfvHp08lOZvfKb8xPeLmxKCpqbzx2uDwJR/KDzwXFQWOOp4l
	 rv56chKi4eKIeJQCvYSJAtB3PQ0OypTtpmcW3dPfwlKy2AetXNzkkfmUC7tAlsh3WhCvb
	 FXzAkGMM5K4zhocFiJ0/EAsPO2mx4KmpKQrYYC3b+PK6UT1wdAoO7P8/To/O9FMjQJmbB
	 CNL6yvi7pvwM/UG8txtzUe9v2e36j9u/ShsleNKnOiZh7dRGCMZ95tzcn5oelph5TAgu9
	 7EJ+WaReLJg1gX7W8R1nnORyFtzQFiOSL0zbGhfWEM2mhh6urfJ83YsdhpGUYwuHhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maQsn9zR;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1568B60A3802
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1568B60A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maQsn9zR
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so91427f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466669; x=1798071469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
        b=maQsn9zR5fgN9zJ+xCxdPX5+BrDot7omlN4gZYCRnuskVaZoE9ECvPrGc9jRFwdbPT
         4a8VyPFGAc+ft0uLKBbNfnGani+kfKC+YK+rmp+ERj4FMZskntnJvk8jWKnkyTMOtptx
         gQ1Q+q1BctM56fuTSNTZ3ApcfT0eXZVIR24gCLy/tjLIIVC1HFsOX8mBRCVjfQjpUjaq
         jIOxleIiQjRmW11VJDNdguyn3ToHvExtu+7uWkYJLbsQKE/kxf6saalLcHTisYUyUF1d
         +eD0DNTLu5ErCVXMK30g2pJwJD2yND4ZEPul1pYh3opvOEcxPNu0TuI/+BgeIdv0m/p+
         ZGSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466669; x=1798071469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
        b=cA61E70LMXcNyf9bcY/u+Hl1Nk4CCtQ7Xs+ENc3hV8Trw42NbX8TzFOgwzT91kgESD
         cU1m1VBYXFAJ//fCJn+zut71zzcvWFDOZoxdnx40XQdZ4KI5dQePBmRTqxV0Wgl2XCra
         H2N23r0qHGEd44i11qfox0jz6kmpS5FitnsQH1jeBMt1rQleVswuwcmy3d/MwFd8euMl
         nnqdkR5D/0MWLP+QM4MII8p+h6mU+dbe0JaISW87sARl4CTBiG5SnBBguo18ITLPkzQV
         6t5m/3GUHGpK5wkRJKN5rEfn0DWLyxV9nOFbvcszn/k8yHoHpCosKOvTaIYtO3LQ9Vb5
         N2Sw==
X-Forwarded-Encrypted: i=1; AL+hErH9C9TIb4mp4Q7A5u3dxYRF4b1fxSe/VN49Twq5vnBKcBWwixMtWkRaQujugU+C3e0bUHCBC2fiaolt@vger.kernel.org
X-Gm-Message-State: AB4q+uHpP+f/fvPpfAOmA7toCsy8S3p3rzjduBVv8S8qinx+BgwDI6jf
	Q9T/YYNvgEdPS2dJeZzAuMBnOfRj4NJYcaJL9xnfly5rqM4ErnNWDBB5
X-Gm-Gg: AZFdTZfUTrHq92jQAAy5lwAruhvl6pQkumFp6efa2BJ5iwgk6bA+A/ybNWqH42Ybhvi
	pu3Vo3unld5r7jQEl637nO7ouU+mwl8owbMHkqBUBnS+sJsbx6v3tsqrKZqqfXdAXT1Lp6+kSCl
	yAiX5cDR62FVQ5ZO5Ci0Hro9bhViwbAa9U2wg4jP1/5RJgZ6mavQKeMHNKF/iWTpnbU1svnamJS
	yG44o5+xCi1a63niZ+9WS8YFAABCw6Cb2/5iPfH0UfRYOhMpVUpeFqCMoj4Ucsf0bdHiH9rdx6M
	SLk0yxfmz5+BfyrHLJqiWWAFVPPiRJGOS+yLjTrIvXfDg9VPV3tPrrbpqBeQLIJi0CbvlS+zuhG
	i9KI6CBlhBMcZZOg/id2CNWaGy7knfQhNPQHwWetwMivHrC/lBGWlB9KY2i1iWqBvt9IkeLF3QP
	b9nHsPt/O8g5JpgQh7w8N5Brt+t1w1udF0+zhqwGljjatJ0GEkVreX/qm1r3qodlmVjb1hkEqlW
	iciDUI0XrruQ/BiZjB0KE1DPNbUPHxBvky5GHUuqfNO80UXK2dAnd2kNUT5kzYeH6cLZNzZ2079
	2pvhOeuXXeotGxaRVCoynzOIoyH1KWVE5a5GvXcT/o4l9MW44oDvlMaJxddwEMouvh7JA3BZ8nb
	+Letl6R+Yim9iMjXs/nStbl7MPkNrkGLC+oY2Y+pcqUZwv3I=
X-Received: by 2002:a05:6000:25c3:b0:4e0:f861:2ac0 with SMTP id ffacd0b85a97d-4ec1e7ff8acmr221501f8f.41.1797466669339;
        Wed, 16 Dec 2026 16:17:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:48 -0800 (PST)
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
Subject: [PATCH v8 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Thu, 17 Dec 2026 01:17:34 +0100
Message-Id: <20261217001735.3242899-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, so the returned error must not
be -ERESTARTSYS: the syscall layer restarts the ioctl with unchanged
parameters in that case, which would replay the already-queued jobs on
the NPU and can corrupt in-place buffers.  rocket_job_push() ->
drm_gem_lock_reservations() can return -ERESTARTSYS on a pending
signal, so map it to -EAGAIN before returning.  -EINTR is left as-is:
it reaches userspace, which retries per the usual DRM UAPI contract.
(Fully avoiding the replay would need two-phase submit -- prepare and
lock the whole batch before pushing any job, as panthor does; noted
here as follow-up.)

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 570e536f8..5128efe9a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -733,8 +733,22 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -ERESTARTSYS on a pending signal; the syscall layer then restarts
+	 * the ioctl with unchanged parameters, which would replay the jobs
+	 * already queued in this batch.  Report -EAGAIN instead so the error
+	 * reaches userspace.  -EINTR is left as-is: it is the standard
+	 * "retry me" contract and is not auto-restarted by the kernel.
+	 */
+	if (ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5

