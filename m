Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004702;
	b=ZtgmGoqZCnjOmwryhLVzyRCFYpw8sejnfN2K3RkXoFJSosKIa0FAqpzYdZiMY1JH9CXl
	 3kHvgeF4dEwFTHNgwwjJAyFFjl8cdzfVM9xMiYP1z1g6MiBXY42vfuyvlsbxwZsHhSsKQ
	 WQgSzMLMM10Ren/8st6jIsoh1PLGKKVChiWmyvlNTgkDtqdaulioHhuwKnXGBD8N05TP3
	 ppfG7vj4u6sU1vdyMiOeeKyME6rFAM8bXN8IIhFZ3wkMUyWvfgCmKSE/fvfJVv6YfR91y
	 /M0PdLIv/DIo5Mj6FNiN/rQSQcWWE1YRVOT/DLrVcqRC1ED2D57WM7ruqsNPT+o9UpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=;
	b=Mu0kiL+K0zNdJWIVE0a4Aq0qFEjpNm8cIqms7p+2PpmT6Z59mOVQgBah51METN4RFfQQ
	 0JwwxaCC3ig/30sR5muKalNnRutiY0wvvANchTznYM8ZqoPxXyHJeYAVDx/c+0CJug1iV
	 nvLkYHFQuz2UOSi1F7gc+yFK9ZO20gsXgh4F0bXnZ4Dk7LLp/OTsvDqJIYfJtuUMPW/fO
	 eU2T3lRJYyv34rczaPFndpvbE/4COERmNO/nr8vwCOLjAxAIK0VoOMrAk9BVI36xdpXJW
	 tpFgn2js31u+XuwEDK6dZEkHdi9CkY9TCLriIPED3Ss+4kwTWDZFMRnRzWmbVetGYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rh2+mujC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E422F606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E422F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rh2+mujC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8271995e9.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004700; x=1797609500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=;
        b=Rh2+mujCziqFpNbQ0g50vpdEw33DJWUK8ai+m2QdA3jNiuie3sRSehI1VPXKDYDN1q
         jhg4l/Rtzze0xXret/ydx8718P50Ntn4KEE3xxhuW3XFyRtv1mcPnwmTWYhqMuMldOW5
         cTmrA/XjoKHWi4Iei2mZto+46MgxFD3SdmjvdZflUlLu6FPIFsJDW5lF8fx4sBVS480i
         TLLp9tHKqIIPAFCdxewNGcsow0EcTol4m14SBWIujT4jpXPvWBZYG6fmE56LtApMr882
         gLkwxrfYtUrguk+lWneH4eJiGH1YRtQo0p4oukwOZlkeHDGQ94HhfnNnfGI4150izXN1
         5vXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004700; x=1797609500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=;
        b=VQgJ4HIHSp6yRBfELPCaNn/SRrDzL1a+moPgUy6WmCFF8tIG6snZ8AVGOeLsXFFZs6
         9bYV545TWJ3uMR08PwtOb4ev7u5hap6LhVAYm8FlxX0ItuzKFS5xtRijZ/Pa/9lAXfxX
         6fxV7EOqUf5lK6E8COCbJk96xqMzFtqF1CsoK0HaZcVI04J8Ly68XIniIZb5rO4YkPzD
         G7qzjRzmY8ccqbWDjOEjr775Jj7hE6QnEDHaZOjxxk3SOypJXyq4xAYThGW4xIbDwfQv
         caXoAoQFN1hidyp9WegU9a+fdJ6I+DKKcNEIdpwMdWv4TnI+JOiLnZFY5iNPPc8raUDd
         ob9w==
X-Forwarded-Encrypted: i=1; AL+hErGOnLjz5wcOESaGF9gseeW37yb3TytUysQDtJfsFR4ZdQ5ODWvq4jd3EpWhZDXJqR9oWN7BBwEX/okR@vger.kernel.org
X-Gm-Message-State: APuU4Z9I4AF6iabbRjrpsO9bYrJLPxAReMeCCwV89XCS5bD1FwrW3MQY
	sqQYB/9DEs+DF9HD9T9TSsw9Oidib5F3nMlIwesGsBM7S6Rjv+MyfCc8
X-Gm-Gg: AZFdTZdg/M1gnXBFQs1VXzsZmfgp33LlTDMn9VkroP9xWW62ibzT1rguLN1g8RAhA1I
	yK77PgdPRj5iJo44FbxiaJ41kK0r01CYSDAqZjyCR9Nc5/Gl4X3/pGg+YLVveppHlX7mIV1Yx5Z
	URK4LQi9dOjKhYL1Psu3qm+WVe7Z7t7E2rDxlxMKpAhcxxWifMuGceZ3mjRdFzCa3F7Sd+WG5VE
	gT6ItB/N6yOgwoNLMMGZ6ZlxmDTH9F/m3VKvSGd1yfsO3LndgUsxs0821VFfY5ZkvNfuQpth5WS
	13NOqZYEvh0aDjaQRb84dqWIA4+hFUZbGjbYS4989U64kN6Ryno690BWd3hVZqhA7YX4D0BSfQa
	7bgrFAInu5PQ6kFSKktb2Z/i6KHJSew34wgFfQ8bh4N+KFe2FzIIqgPQwexyviEXYDrEgeZKKwJ
	1aYtcpuYnIdtpFN42771qNOJQN/IY8vX3teJ43bnQLBciJGHssMuPp/CaY2x2km3ocyf26BTS/H
	JLX9Rmut2Vpj7kNNT2S8k2z5g6/8W3zHBUy/2oKRmqpooRYdxB/a4BqBAjQC2ZTF0tBjMXITttq
	RRJaKIVTM4fHpSHe390DmaZ9/kdNQEX16Je8r7uH3PaUjhgziRqb
X-Received: by 2002:a05:600c:19cf:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc27a58b05mr59891025e9.14.1797004700024;
        Fri, 11 Dec 2026 07:58:20 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm44077555e9.10.2026.12.11.07.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:58:19 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Date: Fri, 11 Dec 2026 16:58:17 +0100
Message-ID: <20261211155817.1788751-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axwZlCfK5b-sNO5G@ashevche-desk.local>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com> <20261211151247.1591079-2-angelo.compagnucci@gmail.com> <axwZlCfK5b-sNO5G@ashevche-desk.local>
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

Hi Andy,

On Fri, Dec 11, 2026 at 17:41, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 04:12:47PM +0100, Angelo Compagnucci wrote:
>> - The USR register is at index 7, not 0x1f.
>
> IIRC the 0x07 is used as a scratch register. There should be no other
> (extended) register at offsets 0-7.

On this IP there is no scratch register: index 7 is the USR. Each 8-bit
UART register sits on every second 16-bit bus register, and the bus
registers are 4 bytes apart, so with reg-shift = <3> index 7 is at
byte 0x38.

The SSD202D datasheet ("SSD202D Smart HD Display Controller,
Preliminary Data Sheet", version 0.4) [1], table "UART0 Register
(Bank = 1108)", page 160. The index counts 16-bit bus registers, so
UART register n is at index 2n:

  0Ch  REG110818  MSR
  0Eh  REG11081C  Access: RO
       USR_RFF   4  Rx FIFO Full.
       USR_RFNE  3  Rx FIFO Not Empty.
       USR_TFE   2  Tx FIFO Empty.
       USR_TFNF  1  Tx FIFO Not Full.
       USR_BUSY  0  UART Busy.
  10h  REG110820  TFL[5:0]  Tx FIFO level.
  12h  REG110824  ...

The table ends at index 12h. There is nothing at the CPR, UCV or DLF
offsets. The FUART table (bank 1102) has the same layout.

The SigmaStar vendor kernel reads the USR at the same place:
drivers/sstar/serial/ms_uart.c in OpenIPC's sigmastar-infinity2m
branch of https://github.com/OpenIPC/linux, lines 86 and 728:

  #define REG_USR(p)    GET_REG_ADDR((u32)p->membase, (0x0E))
  #define UART_USR      (7 * 2)  // Out: USER Status Register

I also checked it on an SSD202D board (Purple Pi R1), on UART1 with no
driver bound, with devmem:

- idle: index 7 reads 0x06 (TFE, TFNF).
- after writing 0xa5 to index 7 it still reads 0x06: it is read-only,
  not a scratch register.
- with 10 bytes queued at 165 baud: index 7 reads 0x03 (BUSY, TFNF),
  LSR 0x00, TFL 4.
- the usual DW USR offset (0x1f << 3 = 0xf8) reads 0.

>> - Gating the baud clock while the port is in use hangs the bus. Do not
>>   change the clock rate in set_termios(), like for the StarFive JH7100,
>>   because it gates the clock to do that.
>
> It all sounds like a really broken HW (integration).
> Where is the pointer to datasheet?

The datasheet is at [1]. The clock part is not specific to the UART:
on these SoCs an access to any block whose clock is gated never
completes, and the whole SoC stops. I checked it on the same board:
with the hardware watchdog running, I closed the UART1 gate in CLKGEN
and read the UART1 LSR. The whole system stopped: the shell never
printed again, the watchdog daemon could not ping any more, and the
watchdog reset the board 20 seconds later.
With the gate open, the same read returns 0x60.

dw8250_set_termios() calls clk_disable_unprepare() on the baud clock
before clk_set_rate(). On the console port, a printk on the other CPU
can access the UART in that window.

>> +	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
>> +		/* No CPR, UCV and DLF registers to probe */
>> +		p->type = PORT_16550A;
>> +		p->flags |= UPF_FIXED_TYPE;
>> +		p->fifosize = 32;
>> +		data->skip_autocfg = true;
>> +	}
>
> Can't we provide a hardcoded value of CPR instead of all this?

Not with the current code. dw8250_setup_port() uses cpr_value only
when the CPR offset reads 0, and here it reads 0x00000001. Before that
it also writes the RE_EN and DLF offsets, which are not UART registers
on this IP. On the board those writes had no visible effect, but they
land on registers that are not documented.

I would like to keep the quirk: it does not touch registers that are
not documented on this IP.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
