Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387939;
	b=EWgL+1Pjv/HqJ9Jb58aORWNR9OTbf1w2/Wu+7peJF9rB5BemeZmnm8wAVk8mwHYgp4/5
	 OFf4GCk63zv/91i/F2fAKFlZI7EcNsHV0Vf/jL8/WDI0fpPMCEp392oxs/8Q6EZAF8khL
	 6DR7RzleqFDPPnh1yUpdguXuVHh2YSH89r8tcY25r2/894c2ZSlIb13C+HnFWvLGr82dR
	 gQqRF/TKb38Tyv/x8gBbmfmvY2AKWP+6MYNbvC2I88Y9yQrWPgIoO3az21lYr89/wz5rK
	 a0X6y+P1KzNEsXH4F+Jknc+uS2AEEfaTZ4LfUlOzv2yJ++W/NL7PXrXkuTGzvSYL+aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
	b=Bod1lfsR2bcQ7lfxKA/Q5jdvSj8ifcPZwRdNdh2nWdZvCmGfK8XfvMVam61HgvqqA0Xd
	 Q6jCfrXrYEcZlJLV+JaqSYczJtsmuoVDTEU786Ny376A68i4s9v6yuGzfhKfaGxX971Z5
	 FC+ld8TE71EbVIyzT7zlg5Qk490YwAVA11xtAbqwySjpcPgbZJC3o85pgNFHjOvDD7HPV
	 C0614cWvsNmD8OkXH0lIQMwlgTHpbsrGAggJ50BM/+25dL9CGOp5SJaA4eXsJWsFwOREA
	 ncCkVC3IrgCfhE2JGI7teyqqhykVHL1dODAjZgkNJTb1StailBOQKXBbjFqwEwVJigQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPNCuccP;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527E0606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 12:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527E0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPNCuccP
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0918f9e6cso3939755ad.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 04:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387938; x=1796992738; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
        b=OPNCuccPS+sq+VBNvvyP7OJzI0C5ia06jKyNOE8ivmFi4xgT0C8MyzHsTJnIt/inZa
         wO8EEaYAS/WxzYHmHCHl47auQ/XrKiQPx4m4JiR670fEb2r7746VdB7+UYuGvTUP5C3g
         ZkWTisJnqiyHTqs/iwAOmEcp32dTjILzYNJEBjLeDkhS/rfVKTwQy4/xG6zZEEx67WVY
         Zu6kNSs16p3DOYGjqHgD5pDcqzPpS6w+VGQHKPrn17jt3GWmCmL7riAwOz17/uRFxtTE
         LbG5iwPXD2FYpbBkcLOAkxR7bo0GJFmpeBXUXdxjSfddSFI1c9KjaOMSm3FhHc3Zmq1X
         J1ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387938; x=1796992738;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
        b=DGd7Xz/YiU4T0wRn+MFeB0k99aiXzjiMDor7ezstY5315XTBmp/TUOtQS1Es6aF4Vw
         PRREAUWhud/zWEQcwjdCMeDKDgoT0epmnpNmAWxUJUxVUvwyIYHCTeuqN5yiRI1gm+aK
         qUkNQW/3C2Sz7hGmvL9JsT1Rnhlcf4CMeNxcrhbrC6ihyxlQSjLDv9XjuhsrLZdljNko
         AV++i4o/SxvSEJzGkw3C/Da3Dl2jmh1A2E0LBAdbMdiTqtxB0ISRYntxCD6zuv3hDDlB
         v2gcvqRmfjsUcC5Yl70X9yalRMBjN9mrasnMOhV5+XrLqDo84X+urMExG1BTz9vP9ZqL
         QHtw==
X-Forwarded-Encrypted: i=1; AL+hErFAmxsOoUVciajWicVfmt6xbjZvXGKj7tfFoqD+31/fIDbEyTWC3MSYy+kx5xHQfrcAXnzR0IR8uf/T@vger.kernel.org
X-Gm-Message-State: AB4q+uH1sb8KC5FgK8LmwG8kYPu9VZPTrXGyIxbCFhLwEY89mbUqahFC
	rFIzzkm5wfoVJUWeB87MPZm8njBM/iDSkK0TMEhMZsFpEN2Jb4qYu6XE
X-Gm-Gg: AZFdTZcXwTY3nOrW7MiDH0gWSeS5TFHnbwkM7izuzFfMLa72lN55COTHQKA0e5exQlj
	pqKsUf6wNYUCa4xFqKRs6gUxBXBY7XWubtWZfZsOA+rFIMVFJsMdOJGWtJbxj2NVc4AKSfXBnlf
	F6ZCiaiwAwQaNiTLV692lLgMnub8Mkjk82WIOqWt+lJ4/uQC4zItjjQy8Dc+cz0SINPk5tzcj7W
	1O4yq32mZLKN9jgs59WcqxkotMeGmM+DEGgfraX6kNq0k34AWlxFS14uAYNWuHZ3NtO2GJJ4Kg2
	EwEVMGOhlVNoJ9gbr54yLtWoDt1vJ5Rxk+0dfc56Qz6XmYjcKGluQQmC5vVDx8+j4+dHsNRmYc4
	8L1XvTLf6QRkVix9fJHWAgJ6DoJRwroCoMIURCpvuB9q/pi9kq/X2yjC/OywgYZbSdz72b41Iot
	rR3ZX45u8UkCTXeKxAXlGod2V5pjJ1KNPmIzdJab9QD4JvTqLaLtmMMs8L7uRCQu4HLSGujrtwM
	BefwXjIKVhlTJHUi23NtSmDu72YpVU5brrlzond4fq7F4aonl/I/MH8c29l2MSIqBfYrrsdiYRq
	C1fPm5VWUxg9t9oob7ULLAUl
X-Received: by 2002:a17:90b:2749:b0:3b4:c66d:262e with SMTP id 98e67ed59e1d1-3b5e06723a4mr1343302a91.64.1796387938510;
        Fri, 04 Dec 2026 04:38:58 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9183919a91.16.2026.12.04.04.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:38:58 -0800 (PST)
Date: Fri, 4 Dec 2026 20:38:29 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: srini@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc, 
	aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, p.zabel@pengutronix.de, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
Message-ID: <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>

Hi Iker,

On Fri, Dec 04, 2026 at 12:57:02PM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 11/29/26 15:42, Jiayu Du wrote:
> > Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
> > across repeated reads and five unbind/rebind cycles. Reads from the other
> > banks returned zeros. With the separate K3 thermal series applied, all
> > seven temperature channels resumed reporting after each rebind.
> 
> I'm working on SpacemiT K3 enablement on the K3 Pico-ITX and looking into
> the SoC thermal sensor support. Your cover letter mentions testing
> against "the separate K3 thermal series". I checked the archive, but didn't
> find it, so I wanted to ask if it is going to be posted upstream soon?
> 
> If there is a public branch or an earlier posting I missed, I'd be happy
> to test it on the K3 Pico-ITX alongside this series and provide a
> Tested-by. Otherwise, if nobody is actively upstreaming the K3 tsensor
> driver yet, I'd like to pick it up and coordinate so we don't duplicate
> work.

Thanks for offering to test this on the Pico-ITX!

I'm working on K3 thermal support, but haven't posted the
series yet. I've tested all seven temperature channels and
unbind/rebind on a COM260 Kit.

The downstream driver is at [1]. I've asked SpacemiT about the CFG
bits 25/26 sequence at [2] and am waiting for their reply.

In the meantime, I'd be happy to send the current patches as an RFC,
with that open question noted, so you can test them alongside the
eFuse series. It would be great to work on this together.

[1] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c
[2] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c#L242-L251

Best regards,
Jiayu Du
