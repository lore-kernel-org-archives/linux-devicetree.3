Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749295;
	b=hvJaq0Bs1bYFPv5w5uyTQd7d40vtKERKC6JFiPX9WtbVndrh1ESvXd++SVSRrw0eCCkV
	 /82heKZ5T0v3ZGkVEHbmuQMxRM9Xv5NF/cDYYsjGA5F6OcOXRjfV1xsgK4NDqEKKc5jTh
	 rVTr3+aPbJdSncpomZdqsnPbrIOMFwkGAiT/A3P9bC5ECZ/4SOJo8LENkGUHKtxvK5dhE
	 IxqJg42yMfZvH5TGibpzZZJXD2eJsbYWM4SLn5Ec2xgJM8H74KrhhPQIzxxG/iDGK+Is3
	 odh3frZ4s+xvHFmGzFGuGlMtzSKb7dYE/2Ptcejv40s9grFIWi3n6V3OeVSVZqkOv6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GMkIoLdkXFWap8qIm/63psJUBDnYjzwEJetmya4Hfik=;
	b=18Wd+kx4dniYJNEvFs31UZdxoiBBMZb5GOXUGJeqneqz8DKWj3jWDHE5kRwffYoVpaSV
	 4kkBzwOv8rgEgIOs3PGnaeLNwKbjbo7FWjShSgKrCWuStxw/689HLZyh1uem/yrz/TNBL
	 lUh6cja+SVQM/oehCRnJvYJb6yWsQrFf1/Zc7LxmwIgmIz6hTApz7GcLWbDpJ26Dih+Fa
	 cKNcLm8Z/ThkP/kPxruvVIHk+6jx05lJfJKhsiTXv4SJ8gaFgzlGuJepZayR6FiTZvGjw
	 jb1rP5R1ZAf2kuPmr2T8GYUfDHJK2w+oVLnNbv4OYyMl7DjKokYOHEfxLrEUCeQ2lAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYqhfnAi;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DC5606A336
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DC5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYqhfnAi
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so1788264eec.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749294; x=1797354094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMkIoLdkXFWap8qIm/63psJUBDnYjzwEJetmya4Hfik=;
        b=VYqhfnAi7BQdko1zmR5mdzb6+if8z9t+l0jThsVvrx+s+IZgHXt8Ij3tmOXFoCDrRL
         wVmPR88D2cDOnLKaAkLTy2NNRLMHH3Ka44hFyw/jDOZRMSGIWVqAKy8mQVLWVs5fZJN8
         x7S+VySBAALl1BfiVcbVPCe70Z8ZUgOn9/X2J2vMZN6ReQKKUPr2mEyDhtaCR2sYSXbw
         VH5MfiMf+jUKn0FoLgsEUNTjCp1oxD1k9ezC6Lq77es6byiI+F267emF3bkhNCvHfeLj
         lgm1WxYIKGXR/M2tS8pYH+4+in5rmcsr6YEuSVJwUPnjJm4RQnKAdemhU8DQl+H/6YiD
         TuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749294; x=1797354094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GMkIoLdkXFWap8qIm/63psJUBDnYjzwEJetmya4Hfik=;
        b=m0VASDIf5R69pjzU9ebNqiZCCHdeNl7em+8OEjUpiTfD+2A0p1wESxbc07mVljkFie
         HupUd6wmYOOJkfSHCpYvOUGHEvbNMmipli9do2MrFL3QSGTElCvLAAW2wwHhKrX8RD4X
         xQBVe/s5KqnFYLq3QCXQDL94OU3fXAeVQxVA6sYUmRwGvkWCq01hb2OINTlid3joSs9X
         s1CoLM/4oLDV2EDTRYngWtOsEcbDR99HBGEo3zq/EyeOZlCLFXj8ay1KXrZpSxtrEyNv
         C6yNN3I2Y5pyWaEsxub9GkLN18DC7OmudedLu65EoV5JaZGFeXq3k1PBk2/gES4Nc86/
         qJ8A==
X-Forwarded-Encrypted: i=1; AL+hErHszchAAreA9dbteGAWyYQGbstMuLCy1KvzBvj4nhV2EsVhl0Y0dcRgDMkoNhhSk2I2QEz5CYOa7VYF@vger.kernel.org
X-Gm-Message-State: APuU4Z8VwsbHcnjVA6uHqPWn4bB/VPimCdaP+KgXjpucUifnBBW18FPd
	9sda+sYs2jDcZTB7ogsMXck3dkAxuf7qZ5F5VZQCI5W+1VyC8+N2CFhNeSnEu58m
X-Gm-Gg: AZFdTZeBwa2Kum4msRSIstazn0iNq0QM4YuQrgpzbiuiys/AvA+ja6CltVON22XgN40
	B5Xyl2wD5/i0Mln93NdsrMAOoiYfzJKGZM8OZV2quSgRoZ993fRPwLLLsABgLGHJZ/CxRGcb7a4
	RBbgcyhZobrK1Sr46B92jDtHaVMNfwo1uRcG9uuH5ceHZYDPhXx1IUUpiyw6a9GmK8AJJuYAMgq
	rzi6iknpthKutdtZfyoEjQbKPcNkxJsN5qVoSpkBSgjm3cchgy3KBOHEsghg8ZqC6lDZdq+i9OP
	KQjmfUsv54eDUWX9AkaTZZhVq7eth0SoDmkzMEekW8AT2TyJHIbNWQd5rOTgiY9eIxmocoKKLOz
	vzdaxGRdFjv0Oli+fUd17DoW/A2pj90olQi9xr0i0vfeMZV+7jtsJX+uVbEh+WeXwSy6nBoPCOZ
	Q7m3IjW1WxwJS1/i3BHAysge3BVnFpiIoxIjwYTqxT3LMaZeolhE6G1feC+Qhsv9Cuf6ZFssy5e
	Qr2Xl8lJtG47rBlGVIQ2pXgcvZhQN36lpyC27iv9wT1VsAkK+K5nG+EU6JMIQCk14Bq+iB94K9e
	fR+H3kWV1icpEx7R1QELCXAtB8aORcZgfqS1Si/VP1bw3AYGfnRcCWGKp+pTYgj6/hqQTfaBavI
	=
X-Received: by 2002:a05:701b:221a:b0:1b5:fdd0:6025 with SMTP id a92af1059eb24-1b5fdd0622fmr179405c88.8.1796749294261;
        Tue, 08 Dec 2026 09:01:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm53657877c88.0.2026.12.08.09.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:01:33 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 17:01:26 +0000
Message-ID: <20261208170130.1280475-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com> <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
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

Hi Angelo,

Thanks, that helps a lot. v4 is out:

https://lore.kernel.org/r/<v4 cover letter message-id>

I tested it on a Mini B from RAM with the root on the microSD card, so
booting from the SPI NAND and the Mini A setup are the two cases I
haven't covered; your Tested-by on those would be very welcome. Note
the NAND partitions in the Mini B dts are those of Simon's U-Boot
series, which matches your setup.

For the timer: with v4 the kernel should say "arch_timer: cp15 timer
running at 24.00MHz (virt)". With v3 it's "(phys)", and user space's
clock (date, clock_gettime()) can then drift away from the kernel's
when the firmware leaves CNTVOFF nonzero.

Looking forward to the Mini A patches.

Thanks,
Weihong
