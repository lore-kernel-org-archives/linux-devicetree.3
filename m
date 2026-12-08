Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749434;
	b=dulum6KsurSRQAnvHdEdK3Mx3hPQlaIA6vwu4//sQuy98p2oGrkmw7u+YsrF4/5yCYxw
	 9JW1ouQ3vdLbPIeezX6SNheX3qxzUZS3w0WMLzISTZ3aICDEKiOohyJlNM+GR/zK7AXCp
	 8G4rDRpVmDBFQmOa7SEnjVlaJoqD9Cqkm/8Z4vgZTPVTJyWLuBMgVoHJz4uX/TvH/BLRl
	 HSrlT7PNUyguYwtgp91l+WlHvclTU9nKUMsVvEt6YXa98GdvtaDROQ0To3OSLpFFMThCw
	 DAnedicafxsE8yvA3dfJlRIwWlYCh3uXGM5Htc1AnxI/0B95jBE7Sv7yI9AHD2ITApw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tPtoGmg9PcKHcgXhwPumZCyGeZsYoBeuyNIW/RiS0Ik=;
	b=QEOsgCLZ+uQDHPBQ/SD+2ttdFWvwAG8ghbZUFVtep4bS8rMytbu0MGRLlQzSW5MLpxG5
	 UUJ2uzdTgsYnufkarMEjaO2atN4ViMXDMTouGQzlwNprgkXC2Vvr33rMLAjp7xr/9ixLg
	 /kcjCtPI0lxgHx3g+O36bNFWL2Ashy9ui9n7/IiWw8v6YXmo9l7GglJNMhpPnMmfpeh0y
	 ekFDJhm+cMsHiBTuwJr+6T0zgg+2mXWcPOgObav3tDv73R7N9EbWIjehulclr0YnJRfKc
	 0X0tHO1qAEKs56NTFNbNtwGCU/Rpun0x2tD0gf7A/szP9kGVMqjvpakkk3pvspHHbKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xxr3UwqA;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC218606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC218606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xxr3UwqA
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10396195eec.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749433; x=1797354233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPtoGmg9PcKHcgXhwPumZCyGeZsYoBeuyNIW/RiS0Ik=;
        b=Xxr3UwqAhQPPy7aJK+JJegEnY7faRTQwkbhYtru0SMVRGGPAq9mRzuu5HhW7gOv/Fu
         +s0N7TU0nRZFL2sgXTjLSJHBGuLgGC9wVMiWa3OG9ZLtJw3a7Qc1IzbdanCkpb05umpn
         MTOy8spHZyMiHsi0ROpQVCC8c5ujC5bhc+YxTssCYPI0ckTlemHf/5vM7aZmV+/+hLXZ
         2C7cI3Hb1VkvvaDIyMxyW5ldUEoNnS1S2E7GDVqkvEL5L3niCBea1RmM3WAyuJIxOOXc
         VmccvhSnQfEf2HfxOssxFDOGulee5jSrIoTckpjquAccFSVnyJYqHc4EKSuWBHDCFs2Q
         TjRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749433; x=1797354233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tPtoGmg9PcKHcgXhwPumZCyGeZsYoBeuyNIW/RiS0Ik=;
        b=opEj4KWlQa1uh4/LFw0qYPMxHR70dEp5ca7PJtU6Zfc3Ho3ObJIEk2EVCQq4xMRXaV
         u2z3I724nr4ZeOS+GO8YxWuKThXGH2vqaYFFC/On9qhQwJWkcaNfw7KGVnkopcmebx5X
         fp3uA8pYrf5P6N7jvLwW5cKudvbt61XGmk79hfiQSdCf1L8pUTIPQzMI7AN6NXBniUbB
         E97SLF5FtWBTTk+WX5s5PHFwv9607C9rM7o+6bIDHDSUsoE3w4TeAi9MCtSOvbeqbQda
         wN6okgKejM8IgEUHiCpdCiEZarBeWCG3IMMg4CpYfj4CCqJrGL2sUd4ubnJyWbsnnmC4
         SQxA==
X-Forwarded-Encrypted: i=1; AL+hErHoYe+qMiUK3UchDGTLZwypxxpc4dbL/mH8bne8IJBX9BkwW0ZJPVENyFUvpxzNep4GvJuJ4MtmSJoQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9EM2ErfISLZeOMgCQfabZIYZlVj+mWBL2KdpVCiFTW2d9rqpyC
	5yo13BjxcunR2dBG0sTxr69FVmkvoYw4y5GZ88ThIVTr83Xc/YzIkBoI
X-Gm-Gg: AZFdTZcO/mOX8LXWVxFN810mtBAx8YBjkIqZ48n/G2WQfZpHhE2AVyyMhqZPv2Nzqxh
	MuqpLRATxRAJr0pfWkAYirkEzhutRYwhzwPby8O9IHaQnHJ2UyHrpYN8JSMW987Ky1xi0zUMFo4
	Bp70F9fc9mpjaYIfMvzLg7EeCJB93p3wkbvevqr+PQrksy+5pk5DPz1R/O3JEDEYRbpTXwOwgkJ
	89U2dh1GUBbG3EtRWwFDBMA5cjaBODhRmK/GAbxtbjhBi7OAyyjNGxYzRXYsW6FZT/WildolsW2
	79uXwh88JO1/Of2s6QC+DXPT6z5SghmQtIjGLZ5yRgR/273nTbCDmLpIw3IlvHqyRyKyNqtunjd
	dAwRXuF3/bhbuxQD89q9KdLF23rWWs4kEYQZIgteWmNdiNTQMj2GWcDj6q0381xn87G90WRYzBt
	/KocNJjdgOUJKd7aZA0ObMGQDDIWR2ewv7CSB/YgbRgeKUcvaIbSsV6xd7T1RJ6rnjcKj3IzmPO
	BsqRBZfubMJs/crXo6GseZZP/XuqCNK6qof8s7HlVaZLzilCXxU9wD55sJca/FLNBVxSWZb3oBE
	kqdtWBy+5Rh+ab+m+S0vTMmti8hLmOs37c6mQ73KxdT2h0hPXpUC3A813gNtHDJRHaLnjL/CsFI
	=
X-Received: by 2002:a05:7301:da86:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389bc5e784dmr81642eec.38.1796749432745;
        Tue, 08 Dec 2026 09:03:52 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm58512514eec.28.2026.12.08.09.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:03:52 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 17:03:47 +0000
Message-ID: <20261208170348.1280760-1-weihong.guan@gmail.com>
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

https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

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
