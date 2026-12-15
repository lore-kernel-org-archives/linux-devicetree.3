Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358216;
	b=eNGl9Lnpvg/4Kd0sfAbkqk9k98KQV4FbNOlywXViHQb2NA+D3ZaTlmY2PjrtJRWYHwVR
	 v7akqDKwNJ0xuRdwrXAZhVETq9XnD9ph4noDzfKbuGwIy4ayivYf9Ziur8rscpr07GSEn
	 ysyjsOzbGqsnU3xVIIhnNOYSd7FgDpVfQGabOYLLrHrxOY9DRm+c5G8rhBpcsatS5Mdys
	 Dk5y6yg1KMXepaiQjblli1OhuIuftYVUnOJdkhkNYnDWPfGjK7gNthHMaMBqFC6S7I0aa
	 3qEcjLFZSJo2UHTPa2UQmHYBXS5VrCBMxrMXcrObZIuYSJd01KYcVPqh6klUiOYXWHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
	b=O2KC87CHDX0tarjvTHCXVM5tOewRgpm33M05I4ss1egYmU5sLIieJ987G9b7A0mKTWW/
	 LSCtRw6XzpzYvurC1614OtXOmNdZ+X1JkOXu7D1MK/PEQoVK0kCesjvuutVcTE8dnLIN4
	 fUS4zVPuiA0nh8zcxynuhLQrfyAEQyccmXnL5UxGKhdIGSibJ58d748FnECFBpvYhc5cp
	 CWzzmReZrCSd2U0+m1/Iy0DsVYYTvZ6NJcnx5WH+JIzB8oLFyAFpr55qMNBenb36Vw7x9
	 3iMtj0kXa12EarVEPgRMrNrHSu7/Au4TmfTzXg5ivRU72mJJ85N+1MYgeemlE4mF3OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1ab3X7k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37644606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37644606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1ab3X7k
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c649bfee7so88110785a.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358215; cv=none;
        d=google.com; s=arc-20260327;
        b=QJqVa2/aZzRKAsSohJ2LuNYCRP8GSPUGehE2AC+kxtA0HImF6YzeeTfQN5RKLQ8qV4
         gQjY5aJIPLryjBlpqiKzXrvkGdME/od7GujtrxuudRWxlPa3qKj3JdIRkopADGVhMFT7
         alaDYKtfp/8fLuF5jkLL7XSBxIhuAmm+//Ry+Z925FItMDpf8d+zGYLLMOPBPr80xz/O
         5sg8EpOzHlLMse1BGzoYRFNRTbiiAJMCi51j2KiZgzQvOCTb2RdW1vFoZl2gOGeWxOnP
         bGaLt8c3lwQ9L8lqseALGjBC/cO/oKLZYSZIvEKYWzDJ62UAuvyqwcRip39G/DunRKbl
         UcrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        fh=mpeYm44kcFMZbM65eNpebEB5/Gcdm/GTJ6l3en5Zjbs=;
        b=CWs2jBvbvN1cTJYOcsRcWCverw+bznurEy4z5ZcMgv66ml9PFIutQWI2hsO7+8UuZO
         BhMfkz37hLIeKKIEuHku1HU0gUJYUBBvK/4i15IYM7TMy27bnJzKrcRV2XxtqbPn06rt
         3+11b+VdQBigE0jSglyk88SELOkhXiA+d132qkXtN887Q8uOE74LI0UjCcdXy+MJ0idb
         BHn0AQ2xmlinMbrERTq4TNjTBHxRo3QOP9odkQe9NpkXYQeY5lYy9F2RmhnGP9YYnqhU
         8n6lpQcokT4h4ckUNzVcqL9huSXUhCas7S6l03NfEyfSkSSan7+JUaKnbwKzUJYIzKWq
         idIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358215; x=1797963015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=T1ab3X7kRj43r2mztPhWRAzI8Mex8n90cecFrWJk7E80xmx/d2LOySzlSMeyN4K8S6
         RxrU9Z1bUZFgvyHij5iq3keuHWl74EoDfyPK2zzf8ZnUjrDU92T+t4K01bbsfp9+4tE0
         P5PbPERvR5G/z9boP3ErhARa+O2eT1nBfj/5h7YCiaDNIqUOM5ayxGo/cProwuE3jLqA
         QvY8P1cmpV75dinYmwApjSOzONiAwBZi4RQUajhk7LysnKCjMMWoVA+M7ku8S5UIigmy
         PXxloXMjf8i8U0c50B8EZAyLHfU5zm9wvp4QIpVR3wbEu+vt23KOjFX4wJEzmpMajBj1
         qKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358215; x=1797963015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=GAiO06D3M7ayMcTKnBoLhHrwLM8gGC7vuYkJwLsr/QY/okMW4kNYLNqkcRp2l34Nqu
         0k5d1Eos8yhrUiYF1XnEw1yFCBDQehP2rveUJZgoOnSa6sXWBxhTp5iwGXH64sQzZ83G
         H7darXLh4RQeKCv7K0lrtachGX4ZfGhqsjwJIFj10V/xoXmIMYBUxc500ZD67BVeRv4M
         x9AQYve5Tvx1H7q/XV878vV8FpHT4xo44MOnQ2YnSbNbBBaL+u0E/pAoXNpYXHOq1XFi
         pVKw3CcGeETMvLfCcSuward6UJ4YI9KOd5OATa+SXx8qu+fM5fvbeQsnu5ohEMfDJevn
         wGWA==
X-Forwarded-Encrypted: i=1; AL+hErHsZ562EQz0LbBI3KPEDsq6qjQpOO3LD5eJ/RntIkwopLBt3sSwcimad+QKg0clMQAA/Yos9WjsGzjv@vger.kernel.org
X-Gm-Message-State: AB4q+uGb1NjU7qH78xDFgt2C+h7bYGqGTRfLskdvz3a7XaAA0zZgjGQ5
	NaNMQCwdc9i3aNiAPZO93cHQWzn32EdKPs1ojt4Vh1PPKUdOtggQDWg6YeOeENgRiHdAyKeuZ3/
	r8vFIT8yKJK4x6hOMG1Ppn1/Z+/uivKU=
X-Gm-Gg: AZFdTZcpRCfz2oUUUpWcaTpuGaaqPW2gcpBVrY9rOAyn2FAT2u08ZClZHnJ/mFD1wmO
	efmOsOH8F2n+FPdRB3NNBfM/iQVjD3AidUpX7SpqYA/PtFtsyszHi+oIK/UKYLo0yGyogQLzwzM
	OgH6Pkit6D3aJvuOzzcn0GeJc+VFXGXc3K/QAiWUQD9M8ss6O4SLjsMUOtddzgdYgtOoHVWcfpJ
	p4y35LrQbuZGP2FyQkw6YZS1n3uAzlEXON1TI1avIkdDmZ/4iD5jmMC8Tq0eAfQbr9NiqESw7QI
	S4n7jEYuQ9KP71cvrTvlkxUH2o2CPeXtw5BJ263Sd27edPnEbSW+NhDR4DO7UdvbGjUozGaPpsa
	9kO/vXOjBDS6pyhQcLIaAapme5JtLMAV2Zs+roZ4cpV3ky/MCN8cnOmI=
X-Received: by 2002:a05:620a:4505:b0:943:e946:8c6d with SMTP id
 af79cd13be357-94b00314657mr2031829385a.72.1797358215157; Tue, 15 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129014745.3375923-15-akkun11.open@gmail.com> <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
In-Reply-To: <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 03:10:05 +0900
X-Gm-Features: Aa3M54phskGHR5hJ_avnYX5sRs-bHJn9FGUUcVOW9WtTwIlpHwXb2bECodjWnyI
Message-ID: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: angelogioacchino.delregno@collabora.com, bmasney+clk@redhat.com, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, jbrunet+clk@baylibre.com, 
	krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com, 
	miles.chen@mediatek.com, robh@kernel.org, sboyd@kernel.org, 
	wenst@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:56=E2=80=AFAM Ryan Brue <ryanbrue.dev@gmail.com> w=
rote:
>
> On Sun, Nov 29, 2026 at 10:47:26AM +0900, Akari Tsuyukusa wrote:
>  > Migrating the MT8173 infracfg clock driver to the common probe/remove
>  > helpers stopped using CLK_*_NR for onecell data allocation, causing
>  > a out-of-bounds registration due to an missing dummy slot for ID 0.
>
> Tested on MT8173 (Amazon Fire HD 10 2017): v7.4-rc5 with board patches
> and the mtk-clk-for-v7.5 tag merged in, KASAN on, two boots each way.

> Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez

Thank you very much!
I've added your Tested-by tag to my tree for v2.

Best regards,
Akari
