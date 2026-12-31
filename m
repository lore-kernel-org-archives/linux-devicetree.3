Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728261;
	b=NRTA8L0f2Ug7h91r2mqUzfzXb51q27gbGrwTFFUmr1J+QgtI5y4XZywsteF3hiKEMT+n
	 q2mgtI0ACJ/xF7ptdIxuO0f1jAQ73Il0oDxIrDfxDW7A0wHZrK+qW0ryUveYHFI5zACUh
	 zYTwxYz6krLIc8z7YapfcadKiyVgJ+JPlFJdoPz4jK2H4RJVBh3vML8tLeRDQ/l1ik5KB
	 jY0GJU279TeorVaIT0T/GIMt4UrKmwaeQyDmWSisIravjkE45eUqK9XNtJGSnjHCeTmZv
	 C1AQ6TawxrgrzUw3h7GPPR1krj2By6oOvvbTH18OPSvvRVgqqJwNqJtbXfmfN200SGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
	b=xI5lK+k/8plcALOpNnnsP3S4Edwh35nBSJkDvD9TNDNIj15/HrPlYq8/aIqbZ8iVfBQR
	 BjO9rVlhwTqPl3FvPi8Wpe2PmLhXWiqjkE9Dvzy47GNxYyvG9GpDPOu9CJ7JCBIPN6STN
	 LmcI9Vz7W4pZRnopYykZTsnURq2u2ylPCkaQ7RcDyr4+60casN8d8seYD2Be8RRweuOQX
	 4WeGaTbMOeIyGegAYgdr6fEkboW6jYVbQ1PtagGKoBFXGllK2hUm6OpEpREs3cm6wjPXJ
	 siw1/hu7ixxKKkP1J9lcdVMqFgZrf/Q6gefZ0tach5noXaVcnIKTEDLuOpxMiyhR4KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qG2y/GMT";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CD4606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CD4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG2y/GMT
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so58472495e9.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728260; x=1799333060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
        b=qG2y/GMTduQjzhoqsT72lmcIbE1yqobo6Ajghm6lL1hxdv2inzBN3ZAzkgrmh03q0d
         ybZaxlLVZjx6Nk/+cvcM0E91B5kd8FivqCoBJFaqkwV7DLLpDiLcapjAqE8IvktKlIih
         S785TmsWw7n6XE/cHGVxTAWoBr+c3i69YtF85hxEW9os2+j6NV0oxlgrZfC//nTDwv39
         WgxSGOqA/Wyi85vVcI5oGFHHmRIZsWFLUghgIzQddNVl7vomS+bRt8BPR5RZetDaB0BX
         WStCB338ViO/PBu04FEhW62xd/4MsTq8o+QidDgtptyf1R/lMrF9B8h1KA9u/M63bBtI
         R3IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728260; x=1799333060;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
        b=haQg8MrFmiX9Jn75EONNHc7rqYbiga8I/FygK2figJhiEElD7E3ZPt1yan1x8WMFBi
         gx5JpSVKwEiWcozTi+7G3l/GhhSjBFZjz25OuBDAgqsQ0uda+q2ln9ghTht+libXancD
         PxkSTHg3UsysjO22C5uvVTTfgDmFYhEEaIGSfgWDBBRu1W2K5ZaLCAL27Zo0KquR3e/e
         Q3OrgNhvOxEVR8AH0N77nIMcndK0UDKsm4C9O2aM3hUg7c+vCK08yTAohqZvP/+nXYwi
         qmA2xE/IlE+UHCuYM8lU6iTnXnZwxOg0u3tsWg1qJ2bM8OA3uFU+sViYUmOpOPM+dGTf
         gKVw==
X-Forwarded-Encrypted: i=1; AL+hErHlWAWSSUpbqzhtIs85GUAoyqSTQcvNvxk+W3cn2LY20hvLzJYBjKsPdlXsSMEnRxw3Tzrz5k1tLKMd@vger.kernel.org
X-Gm-Message-State: AB4q+uE31CKhWQ5bPKGmojLdGJVcxzzngPnAruXYDKLPK45MjzcNK9pB
	ZutAm0GaZJHu72nrjcFl2ns55V6dMu3wXTcUXErvwUyHaT2V9FeFOdqd
X-Gm-Gg: AZFdTZe2v8kY7wc74VYKHugX7edpWvIPGSOil/q3GZ7jqhS/VKygpg5Yjyoz6lUh2Lu
	nklx3s4Ot7nWdhDeN4ilUnVBLu4wSEmiF6Fw6x1jfFSAF98/n6eWlBW/szkJufV3LpVDWjsHsYI
	9KKh6LTTqSSR6YAQysCVk0+ah89efcmrqnkxGzi4nMMQNPy68p2ECzLfSU8mUrP0Ged0nGj+OMW
	Jhwh6Wv7BiOFRw2CDj89AwbPhCZ/nIcqOJ3BQM3qNkKQnnLadq5rSLqNjkpmS3DlD8y7cIEcqA7
	269pXMoPt2sJePi+hjeild2vsZRPhGuSDNpkYvFS8f89MYRF5JP+sJUA0F339hqU3LVwVXaMrdx
	dU4+I4JxDFQRmOSv6g1kJ/hqsjYT9mQrXN5OmTbt+1TjFdN2sqtnbnhqUrJo9KyIGJCdu3ZK5DO
	fJ9j2MeF92icb4IweBYHxTL+wbyjJo6FBwO+dGQ44wySWNhhdQTy3MAUniW5h9uEHHtbeccBUod
	XaCcZxzxMySEtoydQsUGUTxwF+cAxuf0R0dguE8hWwaavC8ma/VOPw3rESSZLp1zZlaf7qwitFC
	Y1mPhmW7YJDW8c+dvGd5Lwqc4L5RB3h7PTJbbBFNNDHmMc7pzy4t5/qpNDbXmEzDNPP3v8rr4iQ
	1HDnJNsx9cYRur3J2I8v72eWqJ92CRhvnIsGax8cehIbvou+gkeNZ+A==
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr462694885e9.2.1798728259676;
        Thu, 31 Dec 2026 06:44:19 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm688759985e9.5.2026.12.31.06.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:44:19 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 8/9] tee: optee: bind RPMI services and negotiate backend capabilities
Date: Thu, 31 Dec 2026 14:44:10 +0000
Message-ID: <T8-RPMI-review-p8-3c0f0da2458f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-8-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-8-975b574667e2@oss.qualcomm.com>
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

Hi Amirreza,

> +	rpmi_tee_dev_set_drvdata(rdev, optee);

I can't find rpmi_tee_dev_set_drvdata() or rpmi_tee_dev_get_drvdata() in
this series, in transport v2 (the one the cover letter links) or in
mainline f69035c81d74. Do they come with a newer transport version?

> +static struct rpmi_tee_driver optee_rpmi_driver = {
> +	.name = DRIVER_NAME "-rpmi",
> +	.probe = optee_rpmi_probe,
> +	.remove = optee_rpmi_remove,

There is no .shutdown here, in struct rpmi_tee_driver, in
rpmi_tee_bus_type or in the transport's platform driver, and 9/9 doesn't
add one. What should stop the async notifications and the signal bus
before a kexec?

I only read the code and haven't built it.

Thanks,
João
