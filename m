Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908066;
	b=iQknLclMi0ZbJ0gYEY41TEDTbz2bWSob7hDpwZV3TN8n2kthE4bqsIrdf5hW6viFdpBe
	 Btk14RusSyB5riwjZjgT6ZllkpLfCsBTp0JqAxfqojYd3v9ORqbmxoH/aJr6ZxhmqFIZm
	 gHey/TniRLfngoNQvh0k8FyNiRMgHRIiNBmuIWKMr+pBOuIFWTvCCNRHiKSPviTHOr+QI
	 QMfibrYs8YTpshsTGeBkygJXbCXsERiDzVaviBzwmSbKWfRrFNXkrgmRilnkf4xqMh9AT
	 p4Eqmsg7xbyv3ulBOgs7qFuFhnmbyDNrol4lq55I9sKoWf1nsZI+mSeEIeK3RoAXFWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
	b=jXwhtW6O7C8uHUXOsvJx2h5i/L9pb/CvAXTOKkpLx/SwaTwgyO+BgCtGzZJSDygvHVrM
	 MofEC7VkbNVe2P9UBfk0YI701pnmlkZhE0FE9kUlGn1IYT5YBUVphuxTzlxca4BJVVIiS
	 I48xatBbkSAhtjZp+0Na/NB5cNA8VMp6b7TvodnYGKmcd1P8KEJhFQmGeAWIBOAe26pZv
	 itdu+SEnTjDwLSIxQQUi5Ww9kPLoKP/IN8sp+ccvD0Lw2h0NXtbTPv3S84kTN8K5hdwHv
	 VesGsFXgTONhI4gVW85ObpPb1UNw0hsyKurDYRMtO3eD4bLe9H9KwxJ+Ay751ameN/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAl2Qqr4;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B79606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAl2Qqr4
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1052661f8f.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908065; x=1797512865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
        b=DAl2Qqr48mm9SX3DzGlacgapSleZocpuzAyiuXE99YnkRzLjFLZs/E7njif4HsnFSc
         GBxf8mf/DXUu+9YxHpoOPab5KoYeVyHrlLfl3TDPX7hT2uzDt8aLr1xVLMuajt3/8f6G
         JAjvXcxbMZVAO2UOg4XgIpeF7E9Vso11KHu/zHpRHbOqAOxGv24KVB7zIEC/eNMzimam
         tak4DjwYNnFU6RQwnN+kAnYhf+tt+aopLTr66OV0x0EN0GRxhaMj+Ldt/udPhSmmo4uN
         YKss37SCFnDI2eZXR7t3nyWGc5YdoHVwwH7Y+SEH56TnlESZxsOw7z91G1fAx+eh7TNN
         OoGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908065; x=1797512865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
        b=uUGC7OZWNsqvwe+f+ewpQ1KNqLo6hcEgaUk2UYvusWsZ3P5Nxy2r48L/BN5noUz3UG
         v28rXi+6jaihjF1zoX3U4r5Cz0hSvMMelSJ6fR56Kah8UXf9OGCWJ+w+65V4krwvgSon
         np13U3e2fqfDRAw/v5qJkLETwfqDmGFqZ1792/pSoZFXbOtoRKrybAUeMxs6Zhf1+upl
         ExTI0YBOMqcJZrH75LoZbRHoVImyx3n9RsPbW3rTwG0jI7P7pcxMLIU23XW48nvVYDAK
         fgxWFZlrEMsPz5FdJwfz6IefC0qx97Yzvhzx5v+2S5lhTs0VBT1iiIZpMhYeV/A6iw54
         RSHw==
X-Forwarded-Encrypted: i=1; AL+hErEntycc3kBmBlpgc+9DwxhhU0wqOax7thsT5pg4fhbCkjLDy2B+bNH6xTY4InyAMYpANT40JPCn7Z3Y@vger.kernel.org
X-Gm-Message-State: AB4q+uEwhQvGzNxrVrqHOprElyfj3wBaOCDBfX8kiFpNlV/v5kmRXQN8
	L6eKDzoa8SLlYth2OK5+iIRTie0gZs74CBA+Yf8KJ5i35rqPR2LazvCq
X-Gm-Gg: AZFdTZf39mPYA0t2U1HOQG1wn0msA3r6VKm2qyCHLwOWbqrJEYtiGDBS0xIRT2NOf3X
	fE6ERIfdzn21oFdfuWaGFoAg8+mUWmPK9lbpou042YWW5I61gi56xkZ7/CMs+98uo4hQpLrvXKs
	qsqhqw20LW4uGgjRaxangQS8xcsalgKeOlcWV3w8OsPW73XUt+RLumiVezyt87hIE+skV/O1KYJ
	dall/D+HHkJCmoGTIDXJCJiU7fIPaBXy8Olk3b+dkAXqeCz2eg+4dzWBveFHbPH5mmd/FUcuaZW
	UrPuBo+TPP7AUQgf/SiV5lAm1YdTa3mX9kiYIb8fra0vXpQE7ly9zQ1J+8dluq3ilkpqirrn1vJ
	PdhWzEDVXDM888xHn/5e8gwjyhDRK8a+V5M3Clv65QFLL9E1kw0EU6Eeyan64UOuIIEvJh23aT/
	Pz1FjWDCzHqcUriucX8B0T1Nt8xbBsGCWb9N5TJYzcgRqAfi5+ySp31mBGxgvZgOIfTKN1U8S3S
	27wsyVnOaBkoTafk30JvQM3IkZgk34tPRIJrA+yfVGL5w3vvY/BMXI6e0dRQV6KqH0pEYLGsEoU
	JGvKjEeYxQgs51ATmsmVxoYC6D9d67ADpaZY89iLvCYn3yYVt2A=
X-Received: by 2002:a05:6000:26d0:b0:4a7:557:f96 with SMTP id ffacd0b85a97d-4e045d60485mr10848408f8f.21.1796908064599;
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13035840f8f.43.2026.12.10.05.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] ARM: dts: rockchip: Add support for RV1106 and RV1103
Date: Thu, 10 Dec 2026 14:07:41 +0100
Message-ID: <20261210130742.2028484-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165948.1280063-3-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-3-weihong.guan@gmail.com>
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

On Tue, Dec 8, 2026 at 16:59, Weihong Guan wrote:
> From: Simon Glass <sjg@chromium.org>
>
> Add support for the Rockchip RV1106 and RV1103

Tested on v7.4-rc6, on a Luckfox Pico Mini B and on the same board
used as a Pico Mini A, both booted by U-Boot from the RFC I sent
today [1].

The Mini B boots from the SPI NAND with the root on UBIFS, the Mini A
from the microSD card with the root on ext4. On both the root is read
and write and a file survives a reboot, reboot restarts the board, and
the arch timer runs from the virtual counter:

  arch_timer: cp15 timer running at 24.00MHz (virt).

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

[1] https://patchwork.ozlabs.org/project/uboot/cover/cover.1796900951.git.angelo.compagnucci@gmail.com/
