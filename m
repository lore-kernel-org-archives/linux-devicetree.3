Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653134;
	b=JZybosSmxpx25GNMm0jByH0GJA7GfUQvxcG4Nd1pkXRBL6MEF5CBAm2+q/vWhA/D8vzA
	 hAVV9i9LmcLF7KzYx+y4tIUJZ4bfyKyXS7indevvfDMRE7DRRKu2l+BNzhabQI1KSFPsd
	 /zNhHMYhbH3NbBYgVHa3pSeaViL5saDJJ9gnvbYQBhB7tmea50buQlffXJmX9yd+T/GGl
	 z6FBfKWcO4XvtpApJbvHd0fBjG3Zv0oBEJdjsdf/YTe8HLrtMP6i8sDUlPgTQpavbJLO0
	 LHoN1bGTi27/JZO5xWC7IqGKduW+qssbcipq94rsv9AB7NNI1Jc63OmFieqyGGbBh1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
	b=Zu8NI7qTPZe4VVgLOKVbiSRDi4vIAk5GrYQb/HnOsGBthf038PHNIGQ8xK4IzUM9l2dK
	 PHLHz/FeDdzYknVww4aYcXlAvQePY6n91mHbQt/UdWDW6tSZ0RqZc8bMj5xxJMWxkGMK3
	 gWPDf/ydReH/SpFVb/dKXg8tZffsDCUP6Uw+kN1BRrxX1oWnTr/3VxHlrDD3YAhO1qS4L
	 HLGq8Y46CMQbaLdhCx2fZ7nnhstBeTEFzZkN0iv0QmbF8r0/p/Ji+/SK7wctohJnV5j1s
	 VE1r1Nyoq2hfGXZ2a7jzS6t9l0gJJV24MaLBZWNE19FZB/bcHNKgjU6tfybnPJfPwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXdTgvU;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680FF606A682
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680FF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXdTgvU
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1582190a12.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 06:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653134; x=1797257934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=fpXdTgvU+d5ccs7BYjLlT6uvnW0KwtR7QsSf7zN/s3BdAxAEQjvGgXzklDM7zTwXzY
         BZJy5mK7FYJBwhYeHXC2N6mZZ8dBJHuswZaFXmMXQ4evZN3179A0T8MVUB1MHEzzMXK3
         WwlYYZVGSj1RmbIlWnZf6jE4yQnk89TBhG6d8QEcuzYvnqiK4ccfrf9Q1fomwyLljheC
         zFgnifuZ054RCf/yE+0ZqtGTk35lnd23gGYkV0fmHbHVJOjK5E6my58ICiQsN7QM/xh9
         9+RkW0wAjPuhnvNLBiK7vYOr7A59MTrUO3ktA49fYiR4hsPiaM5c9wpVCI6jemzRFBNc
         UTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653134; x=1797257934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=I4iYXuxvddsg70IwGoIaoUNtA1s0FHhxpASIqovFPtSrRquRtHHjSx02/jMIJOakad
         MBjEFSeSKBAoHJkLYd1/KJ8J36y858DQCK8j1m8SkTbh4tr2Tc9pcVJg7sQ+VFQAv5WR
         4OKSFN9e5J5f6onhOj8F/DQBaByIexc0iHvaNw+ivKhw0NwhhqCxvmwRPqZCgAUPoh/K
         SfcN+sLbrm5K0A8NSb6N3oQaC6lTQwA+KuCthLb4hsAaZmSOAM/ebiiYkCDGRGRZUPi7
         U6picYB9jElZGxxvDzkdr/2kh8V5tdYOg0KY7f5iLipB9eET3MDxdgn2pl953vYQxObV
         JUrg==
X-Forwarded-Encrypted: i=1; AL+hErF+zLJHeQOseUTSohwxxJWonLL/9zhZjI3oi4Ke+AM4KDraOTseEgMJHDD2wfXQ6QCiRbXtEgJxTwEC@vger.kernel.org
X-Gm-Message-State: APuU4Z98pNa+WCCHBvSVgRjsOG9aEUsuxAHuxO1zRFKV7E3LOEoRV4WM
	f4Tie+dJqD+fw2Shv57EX2V60FvO7jtN26iz0kSK/N6mcpYIts93A7Xf
X-Gm-Gg: AZFdTZeXqujh/PdW3CE+H92FvaBZPMjn94NWfNRpuqN3OCSANQovMu7y/CgpKq3UaF8
	aTrRQKXkfUsWezuf8iJOQbpYarbQyQGsW6sSO0H9TlEkrPIpU4034CRSEIlujKnxvVBa5hRJMxj
	bcEctepL/hfWTiEydWclbT6IDJ2EwFEpUqGD7ZDMLi32Tjs08A1ZP0/YseAFvdVlDeQ8TpfQ3Gn
	KfpTGKp+MhEMFSL6ginAxTS7sRbTme5awGld1c5hNCNUOmzOH2k55CuJ0bBe38x8JH5ftA01F7l
	MxuPyOCcM8Q3fgT4ZJkZJ1vhlfjeoz0ckEQQbWYn8CuAZEy07IyPQiqO/Gta/DoWbWJx/yRXltx
	9TCG65e9/IecNaBciMGH1wwVu/VhH5/DwQtuFDMGQ8r3oxHFjY6MrNsJE9i6hoiud3xHDTwAUYf
	5fnPD8tRj1JtaDLuJMCkKnQFV4ILfZTKDMt9msi0CKSIv99R44lcnlBH4vzYRqr60YrLL1yg76a
	ZfnyYRTgiDncX/UZ05+aITDvZXDfhUl2Dei/v6wPJzRMBy+G9DRaeZHsPMwVFC6BwH1RoA/CtCk
	w7iGoFXQNYF+
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr10394244637.25.1796653133557;
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm5085334a12.26.2026.12.07.06.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: lorenzo@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for mailbox messages
Date: Tue,  8 Dec 2026 00:18:43 +1000
Message-ID: <20261207141843.99971-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axazK1i6rGKqvSIs@lore-desk>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-4-gilroyscott1970@gmail.com> <axazK1i6rGKqvSIs@lore-desk>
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

Hi Lorenzo,

Thanks for the review.

> why do you need to use __airoha_npu_send_msg() here? I do not think you are
> waiting for a reply. I think you can just use airoha_npu_send_msg(). Am I
> missiing something?

airoha_npu_ppe_stats_setup() does use the reply: right after the send it
does devm_ioremap() of ppe_data->stats_info.npu_stats_addr, and that
address is filled in by the NPU in its response. With
airoha_npu_send_msg() the reply is not copied back, so npu_stats_addr
would stay 0 and we would ioremap address 0. It is the only SET caller
that reads the response, so I kept it on __airoha_npu_send_msg() and
left airoha_npu_send_msg() without a copy-back for all the others.

> can you just move it in the for loop above? Maybe you need to move even
> dma_set_mask_and_coherent() but I guess that's fine.

Sure, will do in v2: dma_set_mask_and_coherent() moves before the first
cores loop and the mailbox buffer is allocated there. The DMA pool is
already attached at that point (airoha_npu_reserve_mem_region() runs
before it), so the buffers still come from the pool.

I will wait for the other reviews before sending v2.

Regards,
Chris
