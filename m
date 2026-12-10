Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916508;
	b=R73OqPXGhVB8rZWCrp/50cN17GY9JK8osjmWwoJz0rj6mevJW+Si3dGvsIQCoGljj9Zm
	 7BxpWSTj0an0v7uupfmidlg+senOtXOd2iZ7XyF4lcb/0wJn3Ql9WSU6F66P8mV942Kym
	 TRFxhtI5V2c4C8VwB9mVvve20jyHzLhbM9/wG/ejZy3DTsDCdyIHwUDoTCJQV7WDVMZ7O
	 FV8vhDJoi5akMQdl0LiDQPK4qsfSUaRGC8HzB7Cs9ohWMlvCjIBomdF8IenD3ljJJW6hx
	 aIE3IaPxcIdIv7H2ReLv6LPHFCUcnTuPw3vhQ0YC2IVSUj3AJym9rJkJb/aIJ43MuDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
	b=z/cLm4hxOVbFjTKdQAG2do/qOEuGK/o5Bd5l/NOatgPGaOf6jot6rx5dt1COJ1LIbnm+
	 tzDMgeOs2oijq/dMeZ9ZaOEfLrEUN7nRp67m1JnSAN5t4ASSAy3WolvIkp/pw9cBqhlIJ
	 hQxAzZ3kIRkUYtHhJdL849ZQcpezBljRS4UJZSOGMJRAuSus+R43DaUzbjKxO0JLhNJIE
	 R+YmdDXXFRhcbp7WRcYeOe4Gp05/VUAlP+C4XqlNx+fEc9y8oe8ajY/pWEpyZi0Et1f1k
	 L+y/tlFg//JjXp7SRGTyachRCGualTiMSMKmvU02lNxPF5R2I8gaoAGmUwhphOlSbJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKQ6wABw;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE451606A336
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE451606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKQ6wABw
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso907486eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916507; x=1797521307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
        b=GKQ6wABwMrE3le3HgzB5dvGsiB/ot8ocdvNt+4z9f6O+5fXyHXPelOKLh3skGNzjmn
         3NJs8MTC4W8SxVYA4GnFV1/Wxguzb1IeLVy/9haDE9RSML+QeD9Vw423Axi6IkM6mTP8
         6XSsmDhz62jqaiToVH0wCJqY1miTfGUQjRmRtNZHgPX0sQG6+IcPzsfc6Bki77zWeoh4
         ScJ3E6f75z+tHg4Yat6nTUkIVqubZE3F+tftPa7blgb6kxcATz1wkIvS6XP+Ky570r7a
         VScBZVaufEOJous1tlm5u1tqSTwSWHzm4ucQ/8XJi/ecJ0LfPRoI/PKTMX5Rv6HP6o2s
         S46Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916507; x=1797521307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
        b=TrMSogs8EOLE00Jn9WRi2OyOq7oOssnl+vFVSpddh/9qDwFNsDIhG4qugYR7R8Yxoo
         fQm4/PhhTLsQggwH3aTylYqVZKrPnfYV1Ac0cxIWRTE8a6qKyJ7YcY0FRkcu5tov2rwX
         lZYCiTHfEuUjWfqodBO0FNN9ypT/rtmLEa7SelS3oDjzmWQta8iEHMzJxODNkyklSy+Z
         pE8xHPBsxUA9ZJ+TGotLDyASiXV7jnBJ0uq3YdJi9nvdVKZv2Y0h1lLDBvVlXinkpB6+
         DuZqVbzHdcDx55XdxirGNXi5QfNeLxtGn8CgmmteAL8Ag0XK2hh6qaI+DiY1/ttViW+i
         tc7Q==
X-Forwarded-Encrypted: i=1; AL+hErE+IT7SRRvnaoDLgA6dq6P56Q/hT+i7HpOitG2ZX0UVmBblSLZeqjwly7G/4Y4mTe3jOcD5/BXvmPwe@vger.kernel.org
X-Gm-Message-State: APuU4Z9ePQBJjuuwzOK33iD7HzrTvsocOFqi2CqjNhEBYfZ9cOOUQ+R1
	Mybad4m57uRY1nlQ8kJz+GVZ2vlxeTQ/yb6V9K3F0lg1u8VAiGshzoz0
X-Gm-Gg: AZFdTZcw35fYxRURiVqna8HnVVA7fcp50q2bEvMVbjJBdhAo1Eif7+uzazEhX8Xkts3
	r7JfcMeNHyYrDLvwYcx9V/GJJG88Dlu/irrz3qr80eFuZecXO3yH07hX6tIqepW2QFEZebqZ9s3
	mBldwi49Sgg3qdYuFy+2yHVOKk1RA7pVW31ktIKGmMhTOobu1qG+d3/f53RAS+KHCpMCgOoRZYh
	FY7vxUy90roaETbMDIOSAKzxln1el5EpHQK1XWg+uOY+wHnCwajPZnb9e7g3FjVWZSsumXpFRMo
	n8aJsMMlCP5hyAa01dzROTxBKABmFtFFsynObjaMX2UEr8ZrhvkZAA0iZx6mhxjLPKXhePsBVf9
	2tca+bTIT3PJN7Gee4jbngg291CPGCbb1F4O9FvfPb0DPJlJ2vn7xpsAPOM9CSq/LmOY9V8B8Hs
	6eYvCsLhnC+x/sjJliF5w8UTQHggLMZdbvJzECC427TMDjySz/XfEvnSrhvFyUJhPinVfKYR6Dl
	VxzIEKLFs1AcqzyXAnneQ+9aaZiWpT2q01EZhvob8PCQ6Mr8+G5wbuPcZH1my+VLR/DdX3/eG+/
	gfrshR20GjLbcUqdVIQ93PBKcan2/bj2vPJAg8wmO1Nw6Fq3rZcEs5RdzN+azAYm9fpySdLNJud
	7
X-Received: by 2002:a05:7300:7c13:b0:36a:79cd:12df with SMTP id 5a478bee46e88-389ccb01989mr4428556eec.9.1796916506776;
        Thu, 10 Dec 2026 07:28:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm20780654eec.21.2026.12.10.07.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:28:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Thu, 10 Dec 2026 15:28:09 +0000
Message-ID: <20261210152811.1489983-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-5-weihong.guan@gmail.com> <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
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

Hi Angelo,

On Thursday, 10 December 2026, Angelo Compagnucci wrote:
> This partition runs to the end of the flash, and that breaks the
> second flashing with the Rockchip USB loader (rkdeveloptool in maskrom
> mode). The loader reports a flash of 261120 sectors (rkdeveloptool
> rfi), that is 0x7f80000 bytes, so it erases and writes the NAND only up
> to there and never touches the last four blocks.

Thanks for testing 2/4 and this one, and for tracking this down. I see
the same limit on a Luckfox Pico Plus (RV1103, also a 128 MiB SPI NAND):
the rv1106 usbplug loader from rkbin reports 261120 sectors there too.
Reads past it come back as 0xff without an error, even at sector
1000000, far beyond a 128 MiB chip, so reads through the loader don't
reach that region. I haven't tried writes.

> I end it 1 MiB before the end of the flash, which also keeps the two
> blocks that are marked bad on my board out of it:
>
> 	reg = <0x00a40000 0x074c0000>;

I'll take that into v5, with your Tested-by on this patch. The reason
in the changelog will be the loader's limit: the partition then ends at
0x7f00000, 512 KiB below what the loader can reach.

2/4 changes in v5 only in the SARADC's reg size (0x100 to 0x200, from a
review); I'll keep your Tested-by there unless you object.

Simon, your U-Boot series for the Mini B has the same ubi partition
(reg = <0x00a40000 0x075c0000>), so it would need the same end.

Thanks,
Weihong
