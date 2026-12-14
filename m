Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244911;
	b=wFPXjoK7+kCu8VFRdS3YVciWfTB8Jf23AcSW/QEFK3UDsEiZdQxgr5Y0WmDx1ieSm0Eo
	 0TWRLZDtu06kLEIbMNCZoIrIyAmfOWAq/fy0ayVS7F3GuBdwY/vN/kJHt+/x5NHXk/IVS
	 tXwJToeaeqJNVZDP776eTH88DYH6FlO19Kb0R0wvOzrdnwr7bYENSs0CGpWZfQL+disCk
	 DiXsOIuEMIT/Q6Jb/hL7uYb4YuA/8BLM27KOJDp9t8XikRxpB6Tbqht2BSgq428pGoWU5
	 FMl949vQ7Iv8UFzQ4SuuS4QwYKihV+9Kzc+ObS26hQSpb7B+o1jGynazroJ54esQXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
	b=3Eu6+v7pKjRJOGA4INsZNKDJ0VNKCCPCeoqJ8tZVHP3/Om9SCZrCVsOYH4akiO3jjwEj
	 QQ1SUVrEPTXdw1wI//NBL/R1OgEy7OjuSB9pacA4Cb1j6t4KtTgozMw9z0Y2PGaOhhGIl
	 rTk+SW/ht8euMbK2coy8f6x+IDuWEM5NwFujuUITqYEUo1X4WLSIW0W000Qms0+mY/4tw
	 VIRfmWpi9k1hEflKN7IlNouMd8CbYELGbsqhkSZHOXxcqsvmeTZCExqp7Q2Tg3yHpkAAT
	 Rj3pChyBKPLLsXrCYfn38OFspSdeMJ71bNtBXHPg/p/hlGv+9pL+t4l6nkBSgOaZXog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z1Hxnk/O";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB84606A339
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB84606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1Hxnk/O
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so3484480a12.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244910; x=1797849710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
        b=Z1Hxnk/O5bpF7K+rpRtZyxjXBQxI9pRcIkObgp6ZrWZB6y8JqtKiTtgX2jK/2FUq/U
         sUPzlEMfNDyHiconRuzztUcdOzq+B3qHh9ncqJ5Io5QD5gMbqimjEtSuwOTPI2ENYic6
         NE6o/nx+0hIdXi6J+1qMcYuXgD14DBdg7+TK1IxIWtQJ5k6FpK9gEpteGAnFqWNoIGe+
         5r8WGDlMPa+Rpk2tYWdrlX6BeWzRsfn8bIaKA5v8toVbt90ZEVdbmo0tuq4f/LclgP2D
         unzJ9e/LaOx2ujsY8wwKnkwC+3I/mwlGRk+ULP9MR1PwibwvUbH90jmneqgik34TChCW
         BC7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244910; x=1797849710;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
        b=ivYvPZf1mSj3K12l5nhtcIEUGKPicwdxiu4x3OfEh89qxQqK9bpjW3oGPyUoOGqEMp
         LeQcuBYkvMgRWFXoYVn8sNiJ4H7VLOnUWnKeDh2BO42jkWKDil6g5J2kXwX6Uc+sMlWW
         j03zSCGAZZl8TKrFDl4SX/YWaO5UHaY2Gj1NF3EUPGpPFT4YEaUViHxh2DK2eAsBzWF/
         ia/G+6b3dAIXaNGwFMcHsezibivcYAlKwDgv6cf4vAAQ75LpvJMRsbYTj8n2F0artsOr
         UjLK5tBmQQerMZW1L7d4t004ffxm8wG9iBMdulmNsKrSN/uUs4BGMmnvGSh49i6h7C8W
         8y5A==
X-Forwarded-Encrypted: i=1; AL+hErGf2tLxdJ3w3Kz4FumNCv2xeJcfzdfJSyPCRm96euhLU9LfD+9nGNKiNRzXihHmIAKbei7pJVwfpmmp@vger.kernel.org
X-Gm-Message-State: AB4q+uG5uAR2p7WTQWYMHVNGQ9nNOAKIUIppGH3p8FBUXLhoX3f5WOXJ
	fBVilzlXzJlrCBU5r/ffG9c82DfdZATrV2MLPgHI1AL1gDa8yUXnTbTMshUNDEr1
X-Gm-Gg: AZFdTZfhpXZ7DP4sO3Wfjgq3oSOYko2Rm5Bisob6rQ7tk8cJDtBGD6DP3OVmP+sVMiR
	4QcnBCTR7dWHC0o1iLSkFGQ52lrghewWqzvxqQm75l+D5UHD47FL3fdX51HXAzPupy0FTfAYDYO
	ksLEtKV/Chb9Rjty1NuIbV6S7+1LPunWkAE92C72vtX6xmajAcYPM/0iIl6WR1LWnKcFkgATxaF
	sh5tA3FLELkLtIRK76XOEQ1Low4wNsCi0cDUqMu8gixdGYOdEYWHP64qeqD8NtdiC6THvUE5A02
	0/ICY9lsxS/NfPbCFYA4WnROkEL+W8LKh3SiEE8LZvy5pygAObdOIZ2wcKxCqI9VoWQv5Hx1K+4
	SxclIz7uTeF5pLg/86aYfAh4AjM6BxleTMtHq8yE4tSCWjOuBQhDtAl3PXnHdRuwd21bNYHLI5x
	NDnYkupb/KQeLx8bCx5/gmvVYKfhI6h+pFs6w0pMH9Bzv1hPlfNrBJrTbterLoz+P4b1wAfDXGb
	W6MrcqI8W3J1t+o3sBSM+BEFwVqBJwM7HdokoVcVQ0PhVtxtGjyBasekOJGKDmUst8vlLAoP8i6
	dA8DjcQQmuTMWfKLKlAvwkAQ+BE1nrRjEMqZMgz2FRJgzE5OFg==
X-Received: by 2002:a05:6402:d0b:b0:6b7:9ced:824 with SMTP id 4fb4d7f45d1cf-6c3c5ed295fmr2814000a12.26.1797244909291;
        Mon, 14 Dec 2026 02:41:49 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c71ce25a8fsm87805a12.37.2026.12.14.02.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:48 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: Jie Feng <hjf3108@gmail.com>,
	anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 11:41:48 +0100
Message-ID: <20261214104148.2958113-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora> <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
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

Hi Alessio,

(Cc Jie, see the b67 question at the end.)

On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> From insmod wl to wl up with bss out, some rounds of perical, and wl
> down.

Ok.

> https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
>
> Probably need some adapting for kernel 4.1, because I did it for kernel
> 4.4, but I can help you.

Thanks, I will try the ARM build. What I see in the vendor 4.1 config
for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
through /dev/mem, but the module can read it from the kernel itself
and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
A32 emulator should fit. The d11 cores are not behind PCI, both slices
sit on an embedded backplane, so I will use win_phys= with the two
slice windows. I will report back when the self-test passes.

> Not enough, I need to recreate a virtual chip that wl can drive.

Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
ucode). Would you model the SoC like your bcm4708 machine, or put the
cores behind a fake PCI device? And does the PSM interpreter already
handle the rev 130 ucode?

> Which kind of secrets your nvram contains? I plant all values on the
> fake router board for wl to read them.

MAC addresses, the WPS PIN, the admin password and the old SSIDs with
passphrases. I will replace these with dummy values and send you the
rest as it is, off-list.

> Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> initial AX support, using some of the tools I described.

I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
similar" you wrote about? On which board did you test it, and how does
it work today?

Upstream will not take two drivers for the same core, and I do not
want to compete with you. I would prefer to work on one driver
together. I can test b67 on my RT-AX56U and compare with brcmax, if
you tell me where the b67-bcma tree is. Then we can see what to keep
from each.

Thanks,
Wadim
