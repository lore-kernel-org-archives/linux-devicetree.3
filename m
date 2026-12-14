Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280764;
	b=JB0/4S9sxqCSrkhlbokb83y+K2VK51TSNH5WJ43WOm+7utIoXglbyvzyDLutnv5jw99g
	 95Ue6WkDKypB40ciMqXdK+OjzvbxTRYgWTiVlcVRKzBTFxjfK1cQqeGWCcHeXtNU9OTFS
	 rHwmu1qY0KciU7jdN5WUPIyV0ZPLohAlGPB2TbY8MBcBKdmc0sv7BiFQFf+b66U4qjKXK
	 NLLd8cgTldtnadeVqmvmeVJcZ0yHxNFqSTREWq2HgYdPMYJ2VpnD1fOD0cfjrGms9/llF
	 Jz3KSVVKQIpEdMaM+G7nN8k1/UYPNip0Li5haOOd8aWIMPd8HM+POAULytx2Rl96BVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
	b=oJHVv9WzlZVLNpKKUwOIp77484Sm/KI9radSK9VmOJT5hlbki12np8JIFKhQyEI/icxB
	 9k6QQDO8b5aB1j2MCc9JVcQce3TrIIdJHWo6HWZfAe+yW03AIaJefo9uXE1a7tD7ekwAI
	 AEPbn1/EPEZC8i0hXz/pOUnXGkNoctkVe3fuouvHeT08HURh0EfyjhhNf2k1XB30sO0c2
	 80Od6JGQ2UUPqEpyGBjRg19KnzML8SxtRapnFfgbGlt2cG9QJpWrQ/QK7gXF6cu53USCd
	 837NiGM4xRADFcviP62jgSAZFQbzI9UdX++ow5cSbfrTH1PSkhtBBvM5OvdQsX/KpUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdILQ9nV;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4523F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4523F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdILQ9nV
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd84544573so425455e9.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280763; x=1797885563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
        b=AdILQ9nVh7a7yS8+HJUVK5hqoEyZCErU4oUKlNUgjfofW4k5dJeUbpeluXxmJ3DtSL
         3FAGC1GZCqVtvHlkTiBstBDbyoYY1RDWKU6Ug7xV6gJwvq/YxZ6khmKzXpg0k7/IMrcb
         K1Ui604FcoCr2vMUNuyekuJDOWA8fecqY0W9c6G/BwuWNgYbnnValEly+zjvmsQ4BcOg
         HlfDzYqOfrc2Q8Wq9wXa2AWJcBntPb0DRUaXzAvs3RunEnXda6B+ILrkR8GecXtL3ZbU
         QGjcv4UbN163hGoymCn60USh2h7QHMB95XV3lEcvamaz4maiiKEzpl8imZPeRBB9XdPc
         fuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280763; x=1797885563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
        b=cgvB3KZyzCZf7dKaOJzLCP+o/lhdMSmHRYxvbmnK4vmtTzjW1nhvvbrF19PBbjmXR4
         LiTdQgkBCLAHmo3LtHtxVMrFR9mEGgOTpF2qB2lt8ScVJVO/URL6I4Hh/rOiFMmFBp0w
         JGp0vWRnznw+CoC1oys7I9L7RkkoeEBQz9vKhWDFPiyDuM1r9aALDsuCq1SP2qfkjI9F
         7rAIuGXCggrPkFtH2z86FpuknTVKZBwpmhTKR1rGEJz0U/OHAtUB7MUhxsxXD5iShufu
         tWXvd5Hx7w2BH8DXVv8VfJ+VJ0riv3/sxnV8QiODeQ2zUnDjapkh3b2m47WwE2NK6WSA
         bDtA==
X-Forwarded-Encrypted: i=1; AL+hErFTbKpp5KHIFAPp7xvHLK7ImFQRlysJkXa3Qg6v7JufvWLmd2F6HFJ7rH3/h7PclJQrjz4f22eM4wa1@vger.kernel.org
X-Gm-Message-State: APuU4Z9faFTCheR9BTNUdGzD/2ut9dm2x0aBG7fj4U2ydIEw/Le3AfiM
	dYzgDK3CtfjfCJV4t3Opft+BG0YQbYxSJDG5zAFY9CgbVUBxXP7EbGc=
X-Gm-Gg: AZFdTZc0OufynI4Y8h5Sni5fWwjNCCdE6yLR1SlJolLjOgPJ33rZA8bCCpXfqGVhHjt
	dfsm0rLwYEcwYk+Dw+Hbyli2PpTQFD3qpg4CCTlPE/ecNhsKeAw3HQDQF2C0zBJHkMHQ+p7dkKK
	c6gHGckWEDnCqUZDw3TpQqvnaSOyqUDmsdENkKFtdKK7yFcSq5oL0zBgYNL2pFs558zuhzdtKM2
	un3lJTIyM3208V6e1vTVomiSxHMDeVhrO7XkQPpjwYOnxUpaKyeuFxVTyQiQkhQVX+ZOHm0M+4u
	ikKPRi/T2Pl6f/vzDXeh1S60V81Hz53SAPsRgob40DbQzukOv2AhRac7ftREuQchq7UWIDMDfFe
	j9CJwUXci2X8DUGvH7DPPw0fDbSi6TMC+9+92PgvFSaBCI9NGtn+fKuqCdObgVBLWPgdvORP8o1
	JN41DLF0RVzD62frfnLf4u8qpw9Nt4Crqj0AL8v23apzI8Q7y5WDOxOIjq7nXY8Rqvj19M9QJFw
	oB/FDaMc5SxgE2AdYoCJ5Vaz4ccBvh2zRmsAN+f87slMCLXrgL/+NbpCtkK6QCtXFmpXoVovuaN
	s6vdNtZZBSinxqpPi5VVSOJ8xnbJKsh+X8yxlAbq4t+nhUrqsueWnd4FZEERtsBgQYRYPlep
X-Received: by 2002:a05:600c:8b12:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc34d2cca6mr152510695e9.12.1797280762559;
        Mon, 14 Dec 2026 12:39:22 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8ba914e7sm3116865e9.2.2026.12.14.12.39.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:39:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and disable burst transfers
Date: Mon, 14 Dec 2026 21:39:13 +0100
Message-ID: <20261214203913.140479-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com> <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Andy,

On Mon, Dec 14, 2026 at 07:27:25PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
> > while all even addresses (0x02..0x12) are marked Reserved in the
> > datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
> > burst read and write modes are not supported.
> >
> > Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
> > FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
> > and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
> > that regcache_sync() attempts to restore with a multi-byte raw I2C write
> > on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
> > omitted from rd_range, and setting num_reg_defaults_raw without
> > reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
> > addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
> > snapshot pre-existing register values as hardware defaults, which skips
> > restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.
> 
> I read this, I saw in the cover letter that you have a real HW, but I
> still didn't get it. Does any of this (except maybe Hi-Z case) doesn't
> work or work in an unexpected way?
> 
> > List only valid odd registers in rd_range and wr_range, include
> > FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
> > use_single_write, and drop num_reg_defaults_raw so the Maple cache is
> > populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
> > unconditionally on resume.
> 
> Yes, yes, but no reason why. Datasheet may list reserved registers and
> so on, but is it not working?

Yes, multi-byte writes actually fail on the hardware with -EIO because
the chip NACKs after the first data byte:

  # i2ctransfer -f -y 6 w4@0x43 0x03 0x08 0x00 0x08
  Error: Sending messages failed: Input/output error
  # i2cget -f -y 6 0x43 0x03
  0x08
  # i2cget -f -y 6 0x43 0x05
  0x00

So when regcache_sync() tries to sync 0x03..0x05 as a block on resume,
only 0x03 is written and regcache_sync() aborts with -EIO before
restoring 0x05.

I will include this in the commit message for v3 so the actual failure
is clear.

Thanks,
Gianfranco
