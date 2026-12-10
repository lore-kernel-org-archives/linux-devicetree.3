Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908068;
	b=4NVWiNId1FPva0Ysyie+z19NeRwk8kt3E0FsrNTINHvrMcdljP05gZKg3YdPKK38eAXN
	 nGqn04AKEK+WE/aKWsnChgoefM6P8nTF7tX3qkth2zkOiQdePLUJILYe6Rmapy/LL7QlC
	 oYLdANImf/5uoap25xyfBSQEHApJbYQXtayeNHWPNfS835TF+vsqL7pF+UFfnpvpYIvR8
	 FLqinXiQFE1fwO1GiH+PYRcgAH29Qo7NZBMAsU38mF4iH0YBI8Eii+xXWFR0ISFhAfRan
	 1/TLCucemsgyJfaXahVJRkC36fMK8lQvK2DrKukYXsl+ZU/gXDp9x0FdoRpagu2/IvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
	b=SAru3LN2avd4PFeEcgeaButm0LEEhd35o2voK1WqCI5p8zmXQPyccmpm8ZpN0jE2udoY
	 g/+X6EzolUMCk4Ut4caa9ZtO4sOajjWRHY/WL3GyHKHFYJbEKKZxK+UTXbcDZjQiUKEA3
	 0y032dmmGXlKNVzizvuEzo9NZIa/dBqgmO5G7WFkQUveHS6ZbTlLyFibVjxIoZecXBuYD
	 ahuDeBbfEbehxcxd9L9H6kUrBMvBlnFHBTY4gjJOouICwIuxfAEsPtG8GnvA3kxvBKrs3
	 bfdAIQ2Ij0ilqweXtVz/2NQapl5d9LviGGADGKlf6mnGYRcK4GtxEbWzSPc5wqBgGyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nl5Y2/5N";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEF5606A336
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEF5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nl5Y2/5N
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491846221ffso1981136f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908066; x=1797512866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
        b=Nl5Y2/5N99tfqtJUZV8HKQwyhL+KFkiQCQQ3rFdxXzmVZsY/4C2f9TuZcYCItlUCNy
         VJyIjueqvTjI6Dpdq6Rj8b7OTsbL/rU+gEAEmpUDT6ZLbZTf/Tu2V3oQZClMU9VpDR/w
         u+efyvbMq6S8Wu+0p8XautlR0XkL0FgrAYl/CvcY+1AqFAdXCqdk857qRWjD7SUuUg32
         vly51EkOfpry6z5osT01MryH/jms8uXd3LICLSawhEy1y+jwjgeDVjCJHAhul5M67pCX
         z501w7gOzvyWRlUFZN21C3XEGsgBjt318b8NDdE3xFGtsH7lp37NXYXC/u7qjPHlg1oX
         IL0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908066; x=1797512866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
        b=EgHUgiEeHfxzPngpJ7wnyNgb5dILRdVOUKH1aWsVWnYlPUx+Eq1s1z4ceJvc78mnJu
         REL+nifMrCfUuMe6QRf0FMDAT816AqijFoeKlGcQXefGpUoxy6by+J8A/pRw8t1aBmCn
         ygoR/fsb6WkKaje3H+6iPim/Y/v/XUvJFSrVEEnwTmP7OEw7d/d6jOO6+FOHqqbhXB5l
         9kV50Fcj6igLLMnKGB3SiB1yQpQtHt6O7MLtFP809gGVB4twRgDlAK5ODgjWq4Sr/jIB
         No67BxVdEa7h6hsqpzI0PqJhajT9aribjdJNGiPJUvGEVOZUCTq/1S6es+vGVBZHGmHv
         HBKA==
X-Forwarded-Encrypted: i=1; AL+hErFUvacn/lXfljqb4WKMZkxCX1ZeAikKYVQMwD9ZohTPl6cROlHMb5uMn9pH0bIrizDrVoN1A6CtthlZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHRAOag+yRyO3u76CxxgKREypY1fNB/izVUT82YW7zAFUa9QIYA
	tw0Rxn0yJUCBUSjtUSkLec44d9Xx+/SsQZp8El5T+BEuc4Dp4JVDjB7J
X-Gm-Gg: AZFdTZdejZ8q79XwSgxMZFEAh4OJuGLtvW9YD6e1xImHapoyLYzJxUNxEVLf1vz5/1b
	77lYs4Eh9yXljPYfBnb9EK1Wk2ocs27Ha6V9lTfJAjoGAEnOBESHcf4mqwWMKpLZ8PE7/ABPEDn
	2eJXHZ+a6/HaPaxb3TG84k6jAV/nO1VrLgJSe3lLcy7ayeqnLU8K5XcHcCBFaJNK050i9++UUZq
	Ius9IqetgN9iZDQd9znNVzQ0elBw3TcD7kGSLfWplEWoY3uhrcY7ewDZhN4WOseg0qP8sJk4a94
	xlCbFBDKif3PTKAIkRQ9df5LRhzPUEVjkgaAQP8lltVJPibgv5hgjMxKstFR5YDn6yOikSi1CuZ
	J7UTe0xNmGlZ3ObM2fMNR8IY05AXUgUCtE/zefoKZPZrAndaPVOqPIyft6cRfyBYF2dHALcaoHS
	bQR7qz5Pe2tHV0A1UCheaXp1NaBIP/giyt943fB4ZMe614AetAScXs+R326+q1s32XkoIorgyma
	xHWB6/SOBUbE73/NOZCBiAZcCfesS9xU4hDeHGR+SOXUEBQHUsOrCPowYJEABIGUfpYR8quCHCd
	i/+/NAkLVAy80QLj1zhgdy4y0prcr9Uo1CyeZ3oxFYCKO41zF0Y=
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr10126759f8f.48.1796908066001;
        Thu, 10 Dec 2026 05:07:46 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13035840f8f.43.2026.12.10.05.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:45 -0800 (PST)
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
Subject: Re: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Thu, 10 Dec 2026 14:07:42 +0100
Message-ID: <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165948.1280063-5-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-5-weihong.guan@gmail.com>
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
> +			partition@a40000 {
> +				label = "ubi";
> +				reg = <0x00a40000 0x075c0000>;
> +			};

This partition runs to the end of the flash, and that breaks the
second flashing with the Rockchip USB loader (rkdeveloptool in maskrom
mode). The loader reports a flash of 261120 sectors (rkdeveloptool
rfi), that is 0x7f80000 bytes, so it erases and writes the NAND only up
to there and never touches the last four blocks. Linux UBI uses them,
so after the first boot they hold the EC headers of that image. When a
new image is flashed with the loader, the old headers stay there and
UBI refuses to attach:

  ubi0 error: scan_peb: bad image sequence number 2147434259 in PEB 940, expected 1819784919
  ubi0 error: ubi_attach_mtd_dev: failed to attach mtd4, error -22

rkdeveloptool can't read or write those blocks, because the loader
stops at 261120 sectors. Only its block erase reaches them, and every
flashing tool goes through the same loader, so the partition has to
stop before them.

I end it 1 MiB before the end of the flash, which also keeps the two
blocks that are marked bad on my board out of it:

	reg = <0x00a40000 0x074c0000>;

With that layout (on the kernel command line) the board boots from the
SPI NAND with the root on UBIFS, read and write, over several
reflashes. With that change:

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
