Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294632;
	b=i0kETp/gvsjz9prVLcmjBRNhkU/4kM2zIa0Hitd39zUmARiQ0pKC0nWo2er+RaFaRjE3
	 VtCC3VYPih2Y0YyIhsCWh9LdcSyHjubgxwW/URKKfZKen/vg7S3YBHpm5+eA1ov9EfE5I
	 N7UPdehQ8PfK+VfFzEaXtc9s/U2q9rLFtMZVqTBdFhh4VeMUIfi4ao/hMYnNTJgprHxur
	 ib1NG5qsIjSiurEeDCrRPgIlT8oOfJimSFXo4QxKzo2KWO7gheklWs6umg+iOJbwRDQm9
	 scvQJtYHsOL8J2geJJw++vdxq1xIU7bBnu4mgtK7toZNuH1vV84DA0s/Wwl7N8unH8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
	b=rPPSSv2lgwLZl7Wn+mXBWGPn3LhiVA9Oj81aBk3aCcobYGSLT2m8rwEElIJpc/IuePLi
	 FJ0A3/hpnU/lkqCFfoqmKday9TtQiWBAXtW+R6jpDqM3K/fl4JviZqqmhu5Jexn6n6r78
	 dPqWB/MrWvb/jaf2QccovLmYQIfcmP44pbmnVs8a9XGbMBJTyZEBwBX+ReDoJjJDuQWU8
	 iCeNjerW7f4hKsRe8bJJHP5DHXS5o5pS8P/WvqZz4QrrwwZuJ1yi7MMpXGbV9NUfjbL94
	 uWAIEk2sAIgLmiHXAfDB5SAe20fHBxzi0SZKybRy6Z6RURJcarsZHtyrHp8LhNrjCzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PC6cis9H;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A0C606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 14:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PC6cis9H
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3bec6810a57so37423661fa.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 06:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294630; x=1798899430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=PC6cis9HyR/mT9vN0UO0XwMt420ZQcCWdtApRsEgy3UzMbxSSmXy7dWsQ6RRzZOrZL
         g6vx3GjGWpN3HN1/oS6YpGbKgf5o4foxGuhRIx+F+2Uxsa6/lqfkQjurOL3WaZRT0ZAS
         M+TezQZ3PQeoQAVuWOhtlPHubWl5ZmQ4jWdyClUTY7F2SNUauK92wjxR61qLxZih5ivL
         VwXcprOxM2bK1ZPVuHPrXA1GB81huh/XWvuUDwXIPY83GxU/aaXueP6QBAol8a0yDBMF
         6lG81AMjAg9iBkqUtqnZFFqN0PB4/oL/CR3idnR5kmWvnnLfUbop687PQSEtzSFS2tVS
         ghbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294630; x=1798899430;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=anjWfyDT0kDJnXsMGUaIrVEBgwS2lf6X0frM/xFpUK5rmxLoB2LAR7FF4OZzTLzTdC
         cO5hJeUjPGkdKzgV/7zGzJtpBY9g71A8Oa09GnE5qzbyBZ58Xtlmb+EQ8EgUoRikykpu
         8Q+WnL//rBkebJuICH/pTYHaypQxzNxEzMhyYegndfsDXk02XnAWKXj+gpFrWYSLiitH
         acN+TFak5SqF0IT5Wzi9G9QNlqbOdoyzePfbob9tHI7Rk4DlaYXyxg4fk1btPMhrEs78
         aWa1tTBFfQL29KjYejneWHlyK5Y7W8S5Z5tYBSVp3mU0M7Kxkjn2X0rYQj6frFDZfAN1
         QgMQ==
X-Forwarded-Encrypted: i=1; AL+hErHb1XJqm+UcewOnjD5aJBOs0csw0JUvSc6q/Hzrts3/pKUTbDpszPpgisKn1ah1g23sRH4G+wU900t0@vger.kernel.org
X-Gm-Message-State: AB4q+uE6dIM3aODuuBN11V2EOSToj8vexPqH1BC0wwuk7M0oCUL6eFwI
	aw8T+hwbOOuCjiRGqKRswBoqUxANE0wFYODWjN305zawzYwqyBCaMd3iBtA+U2UG
X-Gm-Gg: AZFdTZeTHwwzXHONyh3IGW66vOji3rO51T7eh2zkm0+fRBHiSXjNwC5gYIzv3d8bAq6
	cnFl1AB1mREfi+A9j1GF+3/jft21gIuo/8TCi4Cdq05sNZarCwJ2SYNErqh4Tgb3VN7ah+nmLKy
	Uio/5jfjb4LGKFPNSFkxRmcWWu0x+0+r0F4ofGuu3pjlCs8gBc+k19h0UslK3wTse5KbmcKdyjb
	EaO6han1+ttJBn0Yxzuqehlq8Mz0Z4WC7Qmk8M6HYNoaWRBli0uGKtHYLuaAADUxB0/bxZmr8Xn
	XZ0YvcA/4wHVe71853Fso3qMMBLLtyOhmUIldNiybMPIqiiB7vXBNyDuUU5K9409kc82BJ5hZcr
	aUAadelnTeHbP7jtY6Tx5toDL95F+YsXTbU+t/X957hFHILvCEmF6vnMcVkhCPGMsMx6XkdDejv
	MtYsdNpKjcMws7g5h+oNSX8a7xskZpeeBtByM+ZDJg/j4BBCG6bJLLIwS4psJ96gHutQ0ZU53Bd
	17Fpuzx3ItE2E7maL9jyCPo1gaBhLIVMtX6A5AnjPPxLmZBsRircspC/NKUZJlwtcsxoy6U56+U
	Jq45TNUEiD3BX5MdvNPppFLRjff+14ogQYt+vZ7hqGCUHPljoGT3uV0lwGzhlkrRZQ==
X-Received: by 2002:a05:651c:a336:b0:3b0:22b1:5f63 with SMTP id 38308e7fff4ca-3c253b5a0b4mr31879561fa.14.1798294630008;
        Sat, 26 Dec 2026 06:17:10 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm49838281fa.34.2026.12.26.06.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:08 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 16:17:04 +0200
Message-ID: <20261226141704.24464-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Hi Stefan, Uwe,

On Sat, 26 Dec 2026 09:44:33 +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

I don't have a Pi 5 either, but I tested both on a CM5, which also has
the D0 stepping: stock bootloader 2025/11/27, next-20261211, and a draft
CM5 dtb whose root compatible ends in "brcm,bcm2712-d0", like
bcm2712-d-rpi-5-b.dts.

- os_check enabled (the default): the kernel didn't start, and the
  board needed a power cycle, in all three tries. I had no serial
  console, so I don't have the bootloader's messages.
- os_check=0 in config.txt: boots.
- "brcm,bcm2712" added after "brcm,bcm2712-d0", os_check enabled:
  boots. Nothing else in the dtb changed.

Phil confirmed that os_check looks for "brcm,bcm2712" [2]. Andre wrote
that mainline U-Boot picks its memory map by the same string [3]: in
U-Boot master, rpi_update_mem_map() in arch/arm/mach-bcm283x/init.c
matches only "brcm,bcm2712" for the BCM2712 and otherwise keeps its
default bcm283x map.

[2] https://lore.kernel.org/r/CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com
[3] https://lore.kernel.org/r/228b6779-9262-4b73-9864-d887da78fd0e@arm.com

Best regards,
Artem
