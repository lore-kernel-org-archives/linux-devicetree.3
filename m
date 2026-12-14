Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231041;
	b=zY/pesCoiXzGJuH2EqN+3tVdBTnsjXN5oltZCuhFTr0yaY00M+Jvc07VsrP1KkJjra/h
	 7lu9Adevz1GcMtzGhqMH4HAZ8nEQpXTR0/jxy6+pp21XVaFJ4oVVgpaMLFPmtxfnUutJu
	 75wtTZ2RihpOkCmFtg5i0WcKemofaXObfLz0JkymjhffDdv26yznXwGLILbHutE2fNiGr
	 Xo1BEwhJtRWP275qKG5LRVYCXINLO+ATAe9cnNAmKb7ntPz+JJKiAbsUv1BZjSSHkIsMa
	 CR/mTrcbMvE2+UbqaHO5xgHCr9U362eXIwnapkM4FSqJ8tLSoiwoFqH+gy1WqK5d0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
	b=E1W1kGijRTX9S6amvC96C3lJYe2ppKDcXwLp/NWHaaB3dI8CyeBSmTZ4tuWyfeuyQoKa
	 nu8HK9ZhFtLJ/xNbaqhy+mdCprLGT7nUYXZNWZLKwwjji3dzDRsuSz35abV95JcY5wWAW
	 GwnQzjJIOAwS/FJtQdKob2ewpjA0faYUtAAXEmJtDZ3coK6yAVvobKJy31m+vP6EyQ4eC
	 rn3V9TqwpDfkiXoVTO710umOtMLX6drfawxqWmv4wVcQjqy/VwJmI0QmZ+Za/9QO40Mnz
	 lWngKrrEG5tLbik16XBykevXGeCX/b+3FmSda0SuVYFaeoREPDSfG1xwA0wj4EieGPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdT5fswg;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27931606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27931606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdT5fswg
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1433878b3a.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 22:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231039; x=1797835839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
        b=PdT5fswgi/keYh+N1huE5nyvL14fYxJ+uREmQTChrZjMlJVHxAI4TMOl/LkYxnMHJG
         c+wMk7s2Fwhlv2MwTfg23BlWd1Bb4S4MpI3B/p+QWh/NOEVspkOG5KnPNhJplWDZfDLU
         3r8/seWsP3ItFxoOVjsHOTt2EpLudlmgoG8s3P5jEhjKb65Lc3ml/pLbnPvQdszuWJbN
         vzrJSmGvuePsa4H4uq9jHlBBFiCGREpfttX/q0fGhzxoWcwOxmhCzz0UhUE2AUWzM8GP
         LOwTkIiUI5E0xw90UVK1d20/chJRGKdD/XUTsnL1B3xzvYEGOvCH+p8/2dwE5pvM8IKp
         LsIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231039; x=1797835839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
        b=a4I6CAOI5K3Xh7XJ9+A3t83DYZC9YS/TlsDoO5wf6a2BesIAox/MGZwtxnXY6+GflM
         RtivASHFSHTpiWG/Huie5JK8vAPUwrx16EyO3Lan6XANoFtXGgEY2TVqwGyMOHxAyErk
         v6ssOluWXtfdlFNt15BE8swZNO+HRDNV/VyCUeubDGT+5CXH1qW6zO1X7AoKDSCoH9an
         mwPqaaMSgR/Eem5xhfqFEhiqSpLQT2iNKOJJg5tZdv7+he2p258U9E1R7pVPF8ZB7vOY
         0gjd9bJKYoSZV+yFwBleTH8U/m3LdZX0EkjSUXRc8WsIaMFBMIyoFIpsXYJWH0E6Wwve
         lKaA==
X-Forwarded-Encrypted: i=1; AL+hErFnB0ZcsWo3mtGW/g5BSZeeyVjLoDYKAD9eJFMpJe1V5QKubArkGx5oIFdiCYTD4X4lCoC/0GjmilhY@vger.kernel.org
X-Gm-Message-State: AB4q+uE19c4zr/S+EKEEDcMhXnTdcs+rTuycajJi8RLeDItGqY7M206c
	8Ecv/gMbHoGGGfqEnuMEn9OZfgubQ9jxvHuOu5zN+sLp3K9jDSHQuj12
X-Gm-Gg: AZFdTZftaOuthPHK+XX6IJo4D2L+1tUdmnQCEpADmopi3fwyqN2tTjIAvBdREcRTT95
	LH+RGOgoHbacgZzLGecomF9XhaB5VE5R9iCjUypMdY+mmdc+j7PW/nn6s8FPQjoozlNvxNCQYkQ
	5MMO5WQdexTalFEcEJq+QNC2uBP2knJDh5m9C2njpsAHMGnivIRk6UsFgrapPgJqi7HRkI1xtDt
	a7LOeTu0Ajq9p4vNFD9JxFIuM5XomQti2TWSMU7Qgnf9SSw7zV+PAHsv0Ew+vu7aKqKyPfXmVtd
	X84Cttd8ZXhiWyqnZFmJGCLjbE8UyCTRjrSKElfG1B6F02/8fUogxhtplZnLBON6/jpz5FGpudA
	4D7CZt231neINvIK24hVdcCK77uh5lmUgvFQqC66494IPryKUIdc1iY15B2vsIoQi18+GxxUsVs
	HVAVo0bZULGTYStH2RjkV12bOH/t9sknskNAVNEw7i+lA+jb0ram1H3hs22ML+5qLY8Cs9fcIYG
	oOMki1lrnPFG2aW02F0hIn0TDWxzkldINcBYe8RPZby6EIi+Y3I9K4UYEpzFF8jbPyQbkqZNaOw
	vPlDFp0xBLQ9977Ez+SiBZcVTTmGn0MKok1KqdvimGMyseV5O2AlUWzmOg==
X-Received: by 2002:a17:90b:5348:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b8e066ea99mr4748437a91.24.1797231039425;
        Sun, 13 Dec 2026 22:50:39 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b90fdae64csm3193711a91.10.2026.12.13.22.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:50:38 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Yao Zi <me@ziyao.cc>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-riscv@lists.infradead.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <anup@brainfault.org>,
	Radu Rendec <radu@rendec.net>,
	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Samuel Holland <samuel.holland@sifive.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Paul Walmsley <pjw@kernel.org>
Subject: Re: [PATCH v4 00/13] riscv: add initial Zhihe A210 support using SCMI clocks and resets
Date: Mon, 14 Dec 2026 14:50:27 +0800
Message-ID: <20261214065028.3392105-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214021002.2367357-1-jassisinghbrar@gmail.com>
References: 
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

On Sun, 13 Dec 2026 21:10:02 -0500 Jassi Brar <jassisinghbrar@gmail.com> wrote:

Hi, Jassi

Following a discussion between Icenowy and me, it has been determined that
the mailbox driver for the TH1520 and the A210 can be shared[1]; therefore,
please drop this driver.

Thanks,
Han

[1]: https://lore.kernel.org/all/20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn/

> Applied to for-next branch, thanks.
> 
> [02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902 mailbox
>       commit: 093fbea62bbc
> [03/13] mailbox: add Zhihe A210 AP to E902 mailbox driver
>       commit: b4cfbb827ad9
> 
> Best regards,
> Jassi
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
