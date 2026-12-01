Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141323;
	b=y1FgxBzGxaRETDgdxAnXGBRxzQsFdkwSOzpaL78c7oOhvmeeIiknyqSQYiD3wgr9+Xgu
	 9cKQCjHDJTr5CWTut+yEYkiuzUh/iifioOKCJNK+a4t+M+ZJJO76eyO6MhuP16RxhU5z9
	 U1vzd0h1MXVvdjqgdeFVTU+h54kjYM0Z1l15T2j7z1aseTl2wj52GP8kZE6d4VOlFCplC
	 o8f5jB/6igMRPF0F5NjICKF7iCnnVb3GZXIZhpzH3B6Jrm3fpDIgRGJOlmGtSmgpqwcJR
	 0eByhO2PggOla1QvkbGbsMI5g1h0ML8SIGiYoRtX2raEyOkQ/wZ4DxMSYQz71Ml+Jdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
	b=SsM2cfJmrdGEGOzkw12Oy0aaL+vNfJBEai1T2BSsFMgse0f6EsDkdT1Ot80BKTwLfgxm
	 2cMkrBVtK/o9qg6cgPcSMnNjXdu0sjvLrEo2vsHi0+vstsTfPSglcSbqYPPM/wnccub+W
	 aIY5ETv3dmmCsVdQntqlUgesbMqAD0hEl9QJjCMUBAKxaj2KIKv9wQa47h4nFoDNskP+H
	 Onwb/ENFkpvF2BK9RSOBJjmweVwXoirVOGtYxNVpJoJ4WCe0ldyUWJSz5f1yk362VQPKu
	 p/Hs5CMe96xoSBn6VZYBkCdqqPaM+LaYBNxRw+cEuv6POOX4BjfAIwsqicoSbyhaExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmNnkogj;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6412606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6412606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmNnkogj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso16561425eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141322; x=1796746122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
        b=BmNnkogjYggqXw53c4MT6ugyv/M/8X4m8RVDUoeraZw6YNFWCPW4OZtSeIX6ggD2vs
         BHU2V4kT5ISj/5XaytiH5XfTsf+CKPcvmXngZJuuSAlz8oozvj01BP/rC19XWkOR+Hnz
         2UIPrFSbOY1ZpEB8gC3vU+DT/BWObQaub5DurIdMK3QN1fCRZ0peyk2pqcll4guD3Io4
         DoG4lzQekoxdNNNRz7tKu/lLukPr2tbGylmIfYbCrkPMZZFnvNX/Bmbpscf0rLzxjzAp
         pKzleEIsgOW1VrETlzJnl2NA3FDdK3YK+86Lrj44rLV1iQKG5bMZ1As1fO5rvcgCY0el
         WzBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141322; x=1796746122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
        b=Qo5pOmrYaZ0TPN26wnV6mG4dkzhwm5/p+3l+J5iZyuthSNe3bWV9+HmjgSZzFdbp9b
         S3oIYPvPMx/ZwtgdIUjGEMHg27LysgUnwtCNwYpQH4hwuI33FedXLR80aWB3J4oasdE8
         AxFU+ZHhI2sGudPUOqOpQfFt+Gs1sUAK3clMCwCHDF2B344o35xyoyGIKDwayDnBnA1J
         i35VMu2qx5QoV/skIekPYRnd7rbcj3aorWJqldL578SUlSHT7hvmI30WRWlrXeH9qTnJ
         thDLbvHsPyWKp7ZTpEHTFFfeFQt7Whfj+z9ujWyiKnbcFZMpcQ3rXz3HFbsyMfm1IYuY
         7tLw==
X-Forwarded-Encrypted: i=1; AL+hErFLfK/PkmN7Yw4c4lM9aV8R4Xuyh0t1HbtsNtSdGmTMg88zRcAR36D2aCFiGyolj2FbL5SK4xnhGaaZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9tyYGC7gADCsyKJCGVwbAbj+T3hqJ+Q+YNAP8JpamgUZeDGgEL
	eB1yZkynhsd0qxZ+qV5WVblz6oVLiIJsMa7y/x/c49eilmfUJNuy/mHa
X-Gm-Gg: AZFdTZes05pasa44aZ8lUezu5rT72YAe0Bw0+FEzybubQRGuwwjEc2mZzEawwQrrUY+
	16viDPPjn3iwzazNRBB9FStuBoY4c5KI95b7LTsICT+Jb7nCE6ngOYdloXA5AjNDQlAN5dlDUsZ
	kxJ3U5scnK0platTo6gjaMKER/MOBGhxzk1k58JGopuLq9IsdM3ZlyWMbZzZZxcujpx/kJ1Vkwy
	H4zvIp9IlXAmz/EyyV2+R1ygg9prDlVvzr2JLwtNk1wUxEeo2ENZG0IEi2U+u/BBYRrtd4NrR3A
	DMgXBGGtVqu6GmB8Z5TcVmRyMb4TwOkUHdxQhUnkrorvyjktk5PBBO1N22lstVs7D74vNZlJmZJ
	SR/iUtjR0XCZcCWxu4qwylsQRRMGIb/gWbUor+4s9zWZt2FzmkK6p7O3LlaIHsgNpD6yK3Wht/k
	wZNFWNCxS5pDobbhpXzh6V5wxWl7fPbdTK56XzwSGcen9wMKQ0NqliYvC7BqsiBMRbdsIdlVYL4
	QWu/ZQdtY+/cKagBzrpfTu9TN5jsJDL8dJNwSDM/CVsTERn2Khkur47A4C6/Xb5CHRavuYGs8vY
	ApIixyyDJIpXkjNb1vuzOj292S8=
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr54531365eec.2.1796141321670;
        Tue, 01 Dec 2026 08:08:41 -0800 (PST)
Received: from debian.corp.tfbnw.net ([2620:10d:c090:500::4:aaae])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm45280743eec.4.2026.12.01.08.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:41 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue,  1 Dec 2026 16:07:13 +0000
Message-ID: <20261201160713.20869-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

On Tue, Dec 1, 2026 at 9:39 AM Arthur Heymans <arthur@aheymans.xyz> wrote:
> The vendor firmware is not redistributable, and it speaks a dialect of
> WSM that cw1200 does not: it reads bits 6-7 of the message ID as an
> interface number where cw1200 puts a link ID,

cw1200 only uses non-zero link IDs in AP mode. In station mode these
bits are 0, which is interface 0 for the vendor firmware.

[...]
> It is licensed MIT OR Apache-2.0 and builds the three files the driver
> requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
> xr819/sdd_xr819.bin (this one is pure calibration data).

These are the names the vendor firmware already has in Armbian and
other distributions, so on those systems the driver loads the vendor
firmware, which then asserts on the first WSM_SWITCH_CHANNEL_REQ.
Could the open firmware use different names?

My series "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819
support" from Nov 2 handles that, and runs the vendor firmware in
station mode.

Thanks,
Pablo
