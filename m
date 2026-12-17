Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499505;
	b=xWsdNtfKK/F0RiLpbEizeGMJd6Tzd3coLAnBBY5SQMheTKKAWXA+V5FJodz+N4D2JNTn
	 2jMU5yMTxny33XF+M7PFoUHjMi2U0eINieDPc6XwCH77I4Ed9G1vxXJJN4RjgIto5kQiH
	 73F1nM84Qew9SdBZoo2kj047Q+j/pd2PaIGa+n9avhb5enMzElCEQdeiuA1hDYvoLQTB9
	 fanDJxzyEKeNde0DdWiqBIG7km2CkXSuGMk/b6aHDutVjsqvw/xfe0dJjWHhAAEtpW9uv
	 OJATZR7cr2PgrZpyPHvZ24aSM5mFSxfz35lm+VnzXz+taoCRskMxl7w0nGNi70QXNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
	b=dbQSJe1eVqFcmahVsoTSmFRQwvqCGQdNbZ+Umn/OU77GDRno7TW60pkmvQHJ7zDP88x+
	 Q9T9r8ZbWYu1l6q+kbtca3mFs+00n0dZvnuBD3RYbGcWV1vwOmyOo0dua82+RVthdn90T
	 W4Y2LJijbHbe8g+LzK/2IB5sn92ykXwwrap/RBUwfkRi+E5euJH0aNikw0QqqkV6/Kh2j
	 oaaIMy7rUt+TVDeArYD192Ktp+qiQ/RsIz5pYjTUfgqf8qVhY2BTKQvBYgpR/RIm3aZy+
	 d1Sk/LHueynRBJ3b2GawGZRCsXvVc35ywOMmDUHEVo3uGPT8XJergNgCDKQwatdgg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZfuWwNg;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDAD606A334
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDAD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZfuWwNg
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so5176925e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499503; x=1798104303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=yZfuWwNgsbWABzRwOZGpLTd0glV3RMUP/U6oiaT+pWQb6bu/++60ao9jJxXeNnFF3v
         kpwvxfZvOQNVWNDgin9w80GWttsUFQwAOMVj4nqRrWNcbvQaFVyWhGHOkdhn/APO+Un0
         OuQXCX0KJj2s9iekTp2hJSXZVJ2rJAeRMYm/O1Ugh3qnKPKAmZGlM1lguqhDPkmy3tRc
         SeM+Y/qKb7Hs3uBrL6tYOZFfb/P8TqeR0NHKaolIugRXHwLVLh0cMvUYl12t7+6YHa96
         iZygJX09R+lxA69Ayz/lWLFIVtztjm+GrJe3XP/Ts4ff1BIZAoHChY54+YnDoK4//D5r
         Ue7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499503; x=1798104303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=Ro0aUIs0RRB/ZDDbhsvoE4vIAych5SbYLCgvxlrXBNuMfmeQKhDw6UOboZ9HDdbTO4
         9nXGqLKiWv79G/sX4EiA6fDZCqjrfqqERazzM2f4CpwL7M7USe5+0as3vUg/ZiM8XHU9
         us5KAzIRyluL9P2ZDPymUP+PJYKP1i9rp3qHEsjSnhM4FqPg7MCpQb4SX9jQPlOS9hJ+
         16WF6F2Q2sKz7mLdnmypK5PHPajF5cahry9I97ThSwrwVErScScFxv9yMKnx5rWp9uBl
         KtTRfaNGGtgscOoD4gJN07zReDaq8lG9id/ljBDN4FOllE4t/qDH2LtBDideMODc3K+D
         D0IA==
X-Forwarded-Encrypted: i=1; AL+hErFPJZaMH6vwU1ir1F/OI4Y9V5MPXvGgKgODmrydf5brXnKpfGTStxIGmS8rZPc6fRWw1XfznFF/YXPK@vger.kernel.org
X-Gm-Message-State: AB4q+uEvOed+Uo6WHYSJBA3JjPw44Jwgb3RPRuFDNlzwAu3oj9t5j6HT
	A7tsP0yhWxO/dMrn1aVdD3nPd3LeDKz9JThFLQihju1FGCmksyRaFofQ
X-Gm-Gg: AZFdTZfWEk1J20dAls8lsnTX0TB65s6DvacDUThGdddnOHclJzFJf0xbRUgsXC3/8f+
	XEvPZab8R/XyW4rxdL7j4FgygrYJOKNXDzhLEG7GXQ7wBeAn75OcTkczjLP9JAzJ1LLru0gsmYU
	+HzkaXlalxgHZ3fZtaumv6GEVVAUE/Il1qIltOdLHJpBErj2MzDDWoBo3u5wTYx5eRtkbe0+h5h
	kFeK4XH4s32QsfFh6LORk7eMtKiZlvxgZz0PUfsfCL4psGccKQJhMIDiay4Nba5QT/LwpBbKWfr
	3mpwxUVBoI01MbeIwthwgQGzfSRPA8MFGtgl55avLxo86RY0Ad819j0k+pxNO0hmau6ONBeV1yF
	B3SFZDncUuMDuz1hjc8LWHHVl5JfwyQU3jc5gYrnD6GjS7juVtxadOv172q8q4gHWX5g6aVgx7Q
	7eniuBLGc0JtEcoxhaMIvSbc7NQPzcUewgXhHA2QKX9sIR9t9nKI8TCT9Uu6oYYIlhXcjAVOdC3
	18V/UjZNO0jhSP9XtAJXdStwX4djs4nS8LiopQcpSgy4knIDU4egOVElog1CIsN/NU0nsG4CH2X
	SOg7bT1orRrFOVQXPgBuW3pLtkRuWo4UR34bkB+JzQE7pWzVVvn5OR7mninPGofWn5rJd436jn+
	3cQU=
X-Received: by 2002:a05:600c:3f0e:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bd9e0a5c9dmr18608625e9.11.1797499503403;
        Thu, 17 Dec 2026 01:25:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm80713335e9.3.2026.12.17.01.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:02 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 10:25:00 +0100
Message-ID: <20261217092500.2199605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com> <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 4:51 PM Chen-Yu Tsai <wens@kernel.org> wrote:
> Won't this affect FIFO trigger threshold calculation?

Yes. The port stays a 16550A, so rx_trig_bytes uses the 16550A table,
1, 4, 8 and 14 bytes, which does not match a 64 byte FIFO.

> I think this is one case where we do want the "fifo-size" property
> in the DT.

The T113 UARTs have a FIFO Clock Control register at 0xf0, like the
A523. Bits 31:8 hold the FIFO depth. On a T113-S3, with the bus clock
on, it reads 64 on UART0 and 256 on UART1 to UART5: the same values I
measured with TFL.

James' series [1] reads this register on the A523 and derives the RX
trigger thresholds from the depth. Would adding the D1 compatible to
that path, instead of a fixed CPR value or a fifo-size property, be the
right approach?

[1] https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com/
