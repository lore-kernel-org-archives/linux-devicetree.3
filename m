Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916322;
	b=QZZUREAfzOF5l74+bNx1U+QbJoa47Qnj5kEmECSYb9mu3HCy7aT0VLAVKddzjRAtquw6
	 MpbQKI/3ZcDyAT/uK7b6wOoQCsqDpYE9LlIzVojhDnyL9Y8utRmjcLW8BpdNy2tEWXrbh
	 CE8wzWQCRsT+mjFL7T/er1QeRNt7EmkuaJWg6oTHdTzshNlR3zyquIoCGr93ZfXvWzHmm
	 aDf0U8UBDsRqeoOPtDfwbE5tn1vx9byw37Boeqyw43QPSlv+qST+yC/oKzoBnntv7KV4G
	 k+7AdJ2Bu4bXIBS1EI+7KNWAqNmHjnOhaCKbLGHBOxi924P/R6fPsJovCEzROQ1Nsmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
	b=wWs2gqZoaNnJG5PHwV/G5mJT/zWQBqKUm3zbwcZRvkgtx8B0LUQJfGs2l6ltkQ3UZwVx
	 s6EFwcOcwmbgfrhRLNENhbNybWkKPmAxWxxf3PLEELfePvLPgDt2ay1Cj9GJKYHqD3tny
	 +9ehtHz/Of7ym+kesnCLtU/NBNnzS0mmUc0rYxJM3Fy+AsH2p4v6qQyu6PK9A2e/RnUx3
	 NSu1mCUhlrcQv+yNEdeIW3dcJC2DM0sYXJbhfZx6KtSNSicMPi27njxWAnGNLU330mzpN
	 E2P+xfj+9OysUXKg9gQV2hA2HBc/j62Il02bqROAguLMLR8kMyN6I8nMlzDRVBU/0wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BywkZl4x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CB7606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BywkZl4x
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so2777631fa.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:12:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797916320; cv=none;
        d=google.com; s=arc-20260327;
        b=AqdEYyING0FdWAP8tu7RLUjA27P97RyG9psEVLxxhac5UW+vvzxIFJHjQ/1sdeRdDq
         bYQLCHMOMCiR7qDIsQChcASqdMRceh5BEXG2CEcMiwcymjLAcGTdIxHOD0YKAjMzSVGr
         GGEUT1dRHWdSIYGVF9w4DAnbX1OmlTUNJvWrAPTEJtqvGeq9b5nFg71m5wNnr/0GE8hF
         aLQJNfGLWdvv4B6lY2s3YACNGM3Mz8O0eQ9GadcBWcKRIjFZ+bVeE0u26XhByp1wDMgE
         aJOkfW2AL6A+CnRhTPO38WHxL1ib4GZbZ/LNa7T+8/gpeIdilaQ1HaTSLeUsLSKqvHXK
         zngA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        fh=RJpjgFiQ8EuQVdDbhfQPDJURpDotxndMYwFM5fIG9V0=;
        b=dQEwlcYNLspfTNp7/DUjKjMNCFc44Cy+EUSy1bJzCNehoZ5RO6ldckcEj2lbKlXvay
         TvNHBS//K1h371BhVTtEGTM3u4rlNxi2DzRR4/Xjoozj7bQ+MI+sUP1QklM9HogCLVFW
         ZiUhTEJH4bTZyX/+78e33J9PcMdFpYu0q6VqemloZ863fHQ8TS3Po6wJlCEgj5fEHn0/
         LhS+zOBjCJREQQaK3FNn0ge7YWSeBLKGapqdyl5UkNfcgjTPZY50eRmRHAat+uMvlZgS
         kvoWIxJkII+RTVwRG8NzCHWl3W4GPKL/vS5tvTcYihqJ54/pUVNBCa8M4SGRXPtMR5JK
         RMjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916320; x=1798521120; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=BywkZl4x8+GVUKDqVXwpkEbfJnSxqijA9RGC/RjxzD0qaA3+gevjU17UyDmfb6NTGh
         kb4AqzFMCmXMO+mYqMt37adARXzza2l4PS2cTDXlqpE3nipWv76GtzdJTi+MApcZx9AR
         ArX3ZoKbC5m/CqeFglXuP9n8PYnsn69DJX88qHtftgNIbvv0FuZ8RHC+6r4m7tTnjvaD
         bYdpSk9TY/x9UBn9TzL5vYWPYimNUMsS3/O1zjWkF2I22sj3IGy8T9nW7x5YesRMmCy2
         S5WxPmQNlc+SaEco5277zBX+T3cHMUKLTDZ5hkyS8vxTw4eYFbGdOtatCKfNKxHE3eZ0
         YC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916320; x=1798521120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=m8Eewjv15GdoS40kYXVvNsrGriHr/PNDja0ZuYTPiIhl8xKI5kbSgMpALmwvR053+J
         qGS0cGq3CtyqdD693SlDcxU6C+4R2hMclHDL9rfjnrtS2f+eztzz4KMKrBvjc4JgBrqe
         pDrBDTvnlmktSjCuAYfi7psKhnqXw1Dm2P38XEKU6HOi78QxNR9MnlPvptFa3nbWAaHX
         yk6lC5ny8b0MgCLzRX3g3SV3H+NOZzMZ42EzLZklUPAWE3H4BrpV3JjRcVXL7FUmNgOk
         WIyvAljNv0UvJdoTauwG9p39oRWmioT9hqTJzENWPAd/MXrfrMjMfJ+R+8KGR0f6F6Sz
         yyTg==
X-Forwarded-Encrypted: i=1; AL+hErE5UcAlBFD6zv8yUXcaXxmGcYfNMiXhyiIfxk24YsItMrNCThXL8O5GV/w4eVYW2T6TPQZT8vHhuHMR@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ2b7eurSdX5rXk0L+LyvHA2SmLurRP9mn1q5rORk/28oGU45+
	TUkAcF9XZuGNg2opCUYqwLeJ+L2DFv3IxfTJ5L174KMUaIukUD4k19LWwTDLi75tz58wJwVdJ/9
	AreDAOUm5Gx5zDzbCZcu+S3RfxxrpM5feoXI7htE=
X-Gm-Gg: AZFdTZeqY7relPG5IJ7qOV6XIMskWAGEWlHOm4YuNLW/UBkdFFfkV7NisunEROQprOV
	+FwOuWmZR1VmWvfoJXZ8Kya+lS5WA1ge4lZTINLSWTzfFSi9Q4aNjjJr7LGvUGCUnFlh1R+H9PR
	JGjmb5CleAGVVbfyvSKIQ4tSRMo3gQsXoCjWFcN9+X7yGs/W9Fi0UfdX6sNBUJ5NAp2qUzdl5sk
	YXFWbY/tYLpFkW66tPRpgZ5q92ZHLqhNA9yxjMMSsdGrZephgyVlg3rtvoXDHPa+tQMkj4HmdXO
	qhzVptdlwDm/bcsj8Yyw928FQFtD6++2I/+25gAen7Y3upt5v/LzoZzLNMbYTKobK1ZWepo6DnD
	WNy5KzJFvwZLxWFc2Ir7iOQLvR10hzkOdoLBCEjZHaJwRijMPl3D0Oul7Lzp733ZrasKD9EfIZT
	RLXhwmEoyw+ZytJUde
X-Received: by 2002:a05:6512:252c:b0:5c4:fead:5f31 with SMTP id
 2adb3069b0e04-5c5a3cff5a6mr179791e87.28.1797916319606; Mon, 21 Dec 2026
 21:11:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com> <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
In-Reply-To: <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 13:11:20 +0800
X-Gm-Features: Aa3M54r7z4gWA3am8F3TQHOiE9JOBihvwYgmkH3RfRKalNTEYYboG7sO3SA5gMM
Message-ID: <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc, hi Changjie,

> Please discuss with Liu Changjie why they chose the fsl,clk-source
> setting.

Changjie, your K1 DTS patch sets fsl,clk-source to 0, while the driver
defaults to 1. Was there a particular reason for choosing 0?

I saw that you tested K1 against a USBCANFD-200U on a real bus. Was
that with fsl,clk-source = 0, and did you also try 1?

> Note: with loopback only testing you'll not find most of the clocking
> problems, as you don't have an external reference to check if your clock
> is correct.

Good point. I also measured the FlexCAN TIMER against ktime on K3
and got essentially the same rates with either CLKSRC setting.
I only have remote access to the K3 board, so I haven't been able
to verify the actual bitrate on an external bus yet.

One more question about K1. I noticed that the K1 manual lists
two CAN interrupts for the AP:

    sys_int_ap[16]    CAN_0_INT
    sys_int_ap[17]    CAN_1_INT

But the address map shows only one AP CAN controller, and your DTS
patch uses only IRQ 16. The RCPU interrupt table has can0_int0 and
can0_int1, so I wonder if IRQ 17 is actually wired to CAN0_INT1.

On K3, each controller has two interrupts. In my tests on CAN0,
normal traffic goes to INT0, while TX warning, bus errors and
bus-off go to INT1. With only INT0 in the DT, the controller went
bus-off while Linux still reported ERROR-ACTIVE.

Do you know what IRQ 17 is used for, or have you had a chance to
test error handling on K1?

Thanks,
Peng Shun
