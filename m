Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798067891;
	b=yqvwtlPSjeOTXwSd1YeZsprG3BFJukjfzBozOwxKaBLKaNtEy6mklFvDuJIRvNscbNJG
	 xNc2RrhBKrWWaDrVTtkEMvi1i7sJY1plCm9OKNDwKWfxtpA5QwAxFJjFj4AN10iDrKWtZ
	 ojJvml1W5GcWsgxp6zcuZTfjSHfOgHQLVsMlpX+mlSlBPEg0M4fmqtn8mMpDvY5JTBMnZ
	 +yKdAxVoixpvBprqzSQOuIP9oeXZOXk0j4TvIQ2LT6kWOo20lWl9QUvQ05b/yY8THBhM8
	 BszUdO7DYKVXWcv1TfrTfbtfDVLm3TFqKiBJ0egakVjoGqDcpxjAqmsUXDkj/7V7fjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
	b=no7xHsjG05k5sUYJGaBunBAFZWiR6jkLyHb5h2+te53UBIxAdNwmXdJeDOFUdJz89p9P
	 aA+0lfVmKhFvUCwMaYnZAEbVxiNSw6GgwBjycXZXWENG6gFMlXuAa/AqMcPvP6MjMBLQT
	 bBt6vqQvqp8opCpUcJY53S8bjafuDk7ITauhubFTMO+9RnwKW///7WDCeqnvrojYd9AdA
	 e4/qCxIizBJVHDLV14T0SrDffZvgy49ybj+uOAxQXWHSOc6MYnJaljZBCHtTS/a2Tdy4o
	 bwRjy4KT8JHzbf9ZOYE0YBx9t0E0vfJcfvrO2hHGmPtet/pZ27DTKP2HoPHXZovRdUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6gDXyu9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCDC606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DCDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6gDXyu9
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9545d18b1bdso252171885a.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 15:18:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798067889; cv=none;
        d=google.com; s=arc-20260327;
        b=EtnyzojCJWceRxHyMxEyPq5GGp3Sgz9q5ZbbA/PuCBnhxHyvyVRC72T1SOmuMJ/N51
         whgPcDF2AC28T/G6mODFKVH/sk7oNFOquPPy10jOuSFNfD8jTV0WMvGjEmVaGIcLrfL9
         e4T7B9Vuaz2hBkBezxPI3HH0TCdU55Ma4T+rphDRjeyJItAYv/K28cAaomL78efbsOiX
         FK3SKNj0AfojYhEjoGrexTbWo+mLuncdBmEiW0bnHKbme1XdIe7ohTbKTtRtkFoCqcY4
         +g/p/S54EICSEavwkgbAplYu/tx35duS+gPQnZSp3M+pmSLGAUXsND/bize24kOf/1M8
         f89Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        fh=hI6az/U9P7StXfo+0TmuRALWI+78KQ8SqeuLCGvhvi8=;
        b=q9lSpVu6fRuwlGRyxzy+G/H3c2dLq0OujWemCYvrNjNBAFS3/BBosT++NBAYy3tIsp
         afhhR4BATlTFp1QzWVK9wHU5H0ARFTs00CzXrUZK3BdXiRcFfNfO1sDVu/xACDoA9oYN
         H+MJfV6PAXvl89CETc01MRYts9gpyKbvZTgRGXmsoMkZdqh7CjgzDHRmJkUkHx4l/snn
         clfzETL7IWmga+qP1klGxXKmhbG5G4u9onLSzJWrUMaxGxLjwK58Ev6liN58P3JRB79I
         Sypsdq4u/Hp7/9E4+fDrpmCBqjMiBgmV+UiwDkXcRaBwTEH32xkEsjBrD8ow278p8ZDG
         Pcbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067889; x=1798672689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        b=c6gDXyu93KThzlGv+ZnPCZkAYhttFxP+4z6lidSlcSOQn3RM5MPWfeEWOvpsDHLkrz
         xH5Rs4jwOVTQgw+/bmot0vnMMksS9ZlXo3YochI1xoUY8lL6mkH5XQsUkPsHftgiKJBD
         rubBX0NlUJGUlYiHrgZOJyPWtSFYwQ/G5ehU61ogHj0FjM5ZSL/R6najFoXOkFKcPwPM
         ktSApadb9R2+OB0FjXnQHS0yzAo1NT9yJ3nertPk4SwNoIww7IL6lbflPnT30OsXMVKj
         4UbFTAxAdtWR4QY++tu1sJyE3d9RcfWiWN4DutucnrFakF4Wgd29nMF9jrryfjUgfLhb
         5dbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067889; x=1798672689;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        b=iWlJY4xGrQZIdN2PpzbqNK78Ai1gUajTRX9wl7LUBxJwNnA30fHeYlGzlEiqYZDEgu
         ExL2/X4dHQDF0xjZRJ1ORZbRmoUnYJJEaDvUFHM6J5+m4w05mQGdxSYQ2jcK3YYINQ5e
         TgoB5aNPYqxgT/Py36Bjss8aHLSUf7PE+W5D27yBBP4jnLMYryBTZ6/Z5i/JTDyntQRE
         upnKoaUtRchbz28DfvHVSZ/64yknHEos98R3FYGpW+TFgY/cuoLP3FL82PgxHcFxacHA
         ISbHgTD680CqiAW+ogmMvaHYQRr2AJcVkUtcQdgiF6JfziyDsfHnr4i7Ita7ZFYVbuwY
         f2zg==
X-Forwarded-Encrypted: i=1; AL+hErHszxt+qNNFFJKswnNcVZCsq5wbnxK7l11yssLaVVJr1DBO1HrvU8JU0eCGwrLNB2WQGgG+qZA152st@vger.kernel.org
X-Gm-Message-State: AB4q+uE+xvHKxFxvGSiMhz3r8Vhqr+/MSfou/7jfOSCLj+GQDmHe2DbZ
	/59MQwPFJON0VXl79P3H9ha1CSZcnueCKHbDwnPOuoN38opOpQIk2e3LUfLRgLQDsCS6EP/9AsH
	lnzBxm7rsUH/m4gruQvlb4euH0ojcSOQ=
X-Gm-Gg: AZFdTZdwY/KaYrit1pCu0yQbRNX8DjS8Jog699JcYnMi9/NVDJnhiztxWisJtzRUH5g
	nyJsoQ80y4dijPvTSM1Nm9Wwz+NssPqNLTvou+Du0UnT4AhhJwldp3KX+GrfGK+wWN7sJVvrzQR
	2GO92XlWv8T6vASRiSyPcb0O0H67UYt2c04H9dhfK90kAc7a9wvCdNqcaravGHAmw6vzs3lMC/m
	vhBWD1ht/4b+7oioNT8dgGQyZgND9PmmypY8y9heYAB3T1TtATAcVZnK/n7TkIlLSybI55zYT6l
	o8PTQYITnuU1GvErtiF6xFUqIO9fDRv077pFuLc820eoXZi8JLXag8MwPiRItqqzwpNiTbFiilX
	9GOX2caLSH+FwBb7qoDCV9YtflWSyV5rfuyZ8nAnO1kjyuduZrABXt3zf1e1rHhh0pIkJscun0G
	Di7TEFwYo3yO2Df0wwJ/KIFkLO1vHRrazYx1mb2CwEJ+gBsgK0uh9HazJClrEJs+kHaIKLi9+w/
	MLGMTArMuzYzdfv8Kw3LbmtfQ+IYg7CqKdZ2MSrP2wig1tn9UAP/ekrDi2yqbexdWg2BhGlEmiE
	B9BBRnOqVANiSW33fSdbmga+Y9VLqKo2Pq4uGPK+AWvBL3PbDAzam6Y/Ct/O
X-Received: by 2002:a05:6214:19cb:b0:924:99d4:7527 with SMTP id
 6a1803df08f44-9249fc80f5cmr137407846d6.23.1798067889399; Wed, 23 Dec 2026
 15:18:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com> <1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev>
In-Reply-To: <1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev>
From: Will Martindale <wmartindale@gmail.com>
Date: Wed, 23 Dec 2026 15:17:58 -0800
X-Gm-Features: Aa3M54okuWiczJzxZXbs-nwDe6HMRgNDTEjnoTfEgJkDN0TV1HgH6pX8j683ock
Message-ID: <CAEgUAZz6pkp6LKkNVZui5guvjCZ7hY_fynVAKhLmRq4EvBkvyw@mail.gmail.com>
Subject: Re: [PATCH 0/2] arm64: dts: broadcom: bcm2712: rpi-5: Pass the Wi-Fi
 and Bluetooth addresses
To: Luciano Nery <luciano@lucianonery.dev>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	bcm-kernel-feedback-list@broadcom.com, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luciano,

Thank you for testing this, and for the exact board and kernel details.
I had no D0 board to boot and had not booted linux-next, so your test
covers both gaps.

Your unpatched boot also shows what I could only guess from the code in
the cover letter: with e0658261d1d2 ("Bluetooth: btbcm: Add default
address for BCM4345C0") and no local-bd-address, BlueZ lists no
controller on the Raspberry Pi 5. That commit is now in mainline, after
v7.4, so patch 2 would be good to have in v7.5 as well.

I will send a v2 with the changes Stefan asked for and add your
Tested-by to both patches.

Thanks,


On Wed, Dec 23, 2026 at 2:39=E2=80=AFPM Luciano Nery <luciano@lucianonery.d=
ev> wrote:
>
> Hi Will,
>
> I tested both patches together on a D0 board, which your cover letter
> says you could not boot.
>
> Board:  Raspberry Pi 5 Model B Rev 1.1 (2 GB, BCM2712 D0),
>         bootloader 2026-01-21
> Kernel: linux-next next-20261221, bcm2712-d-rpi-5-b.dtb, loaded by the
>         Raspberry Pi bootloader without EDK2
>
> Same kernel image for both boots:
>
>   unpatched: Wi-Fi is b8:27:eb:74:f2:6c. The Bluetooth driver reports
>              the default address 43:45:c0:00:1f:ac and BlueZ lists no
>              controller.
>
>   patched:   the bootloader fills in both properties. Wi-Fi has the
>              board's own address (Ethernet + 1). Bluetooth powers on
>              with the board's own address (Ethernet + 2).
>
> I checked the addresses and that the Bluetooth controller powers on. I
> did not connect to a Wi-Fi network or pair a device.
>
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
>
> Thanks,
> Luciano
>
>


--=20
-Will
