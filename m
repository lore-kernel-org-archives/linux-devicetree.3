Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640304;
	b=PZmpLfMpwJltOSkBOynC8OJWxyBgNbP/KQRyvc08wXQR5JgvyA3fHQiI8asf22ikurt8
	 mPseMHv6R9uRz4+1xAxuYGg/fSu6cFVN23GVtKAQ5nmVX+uHzWViGWVpsYSbFTw2qR9Xq
	 ZB06gagQcGvmERKVd9nGeEEpXyvN4ZwTYa7S5/uZAIP8bgz82XhuOcDNbq7jW53cgyzSN
	 RwQj/v/JH3b49YYOBVW54T1/vK8yIG1z5/2FzpClNHsc2JEpNw4PWfWf52nDBK+f7rCh4
	 y9lI+yxVm2p8daGZlPZJvJ5lkLCP196DPwe7pBM83uvIpz6FIjSwymr/DsNV0Yo98cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640304;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SbFE3C4ulNKbEA8UBkYNV2aDxacEydmx61FuMOQgeV8=;
	b=ZSMAUKFEQ3g/cdSJIbnImCUDn3G6SZptlnyQU/jB9FqzA7JMg5RsPbdEf/ZE954QMFCB
	 HJiziQuGVSIeN1y/dLVhNd0J0awbxVd1uW4cgJv13WMW8Oxd+KH7vHqXdPHPSPBKaTNvf
	 b9V0ciQbjJFyhTx/iTGdoVRJ5goZ8ajsIjEMOgsTPHXr6uFn5UDlhn/mGZLhHqtws+f/k
	 MZei2iEa/zNO8JtXm9NzOuTLoZUs5tI4c76+pDye9BmD53w8Y6zw3KmHIHdKd/A9K3rD2
	 MAMlUwZDRC6CFAfWIjZmuVvPIglacdsNOk35e/jKuM6IGNc1ytEafNK8VBsN0PVIf/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=deXejzug;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F09C606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F09C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=deXejzug
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QDV8r3uGFYk6WQycUW6Zxd2Df+zce5jup41FIMim5dM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796640301; v=1; x=1797245101;
 b=deXejzug+C02V/BVPOPRJk2Zmv+YH8ziSqlDH+ko+dr3MIDrbzhDXRwhtQKXm9bSxKXoziOR
 xHEbDlOT8ydxHZ5s1mCZHYIyuHV4R9w7u2n8uLUTaw3efWlRjZAO2LWYniVkzYrQ1O5tPgEhYR1
 fyJ6N6Kg6aebradhWgtgnf20=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2cb87e96e6295ac9;
	Mon, 07 Dec 2026 10:45:01 +0000
X-Mizu-Trace-ID: 2cb87e96e6295ac9
X-Migadu-Flow: FLOW_OUT
Message-ID: <2a4eee6a-7958-41f3-9299-a36074c4048a@linux.dev>
Date: Mon, 7 Dec 2026 12:44:59 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: mazziesaccount@gmail.com
Subject: Re: [PATCH v2 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Jonathan Cameron <jic23@kernel.org>, open list <linux-iio@vger.kernel.org>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <f1269fd5a90b6b826210cf2f05e62cbf3ac44da9.1796635514.git.mazziesaccount@gmail.com>
 <sashiko-outbox-253734@kernel.org>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <matti.vaittinen@linux.dev>
In-Reply-To: <sashiko-outbox-253734@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 11:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: iio: dac: rohm,bd79703 allows vfs-supply on BD797x0
>    and BD797x1
> --
> 
> commit 46a423f07bec1edbb1b22fa33bc3e8483542d330
> Author: Matti Vaittinen <mazziesaccount@gmail.com>
> 
> dt-bindings: iio: dac: Add ROHM BD7971x
> 
> This commit adds compatibles and documentation for the 10-bit ROHM
> BD79710, BD79711, BD79712, and BD79713 DACs to the rohm,bd79703
> Devicetree binding schema, and requires vfs-supply for the BD79712 and
> BD79713 variants.
> 
>> diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
>> index 1ec44e62f50bf..4a37c7c39789f 100644
>> --- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
>> +++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> 
> [ ... ]
> 
>> @@ -57,6 +67,8 @@ if:
>>           enum:
>>             - rohm,bd79702
>>             - rohm,bd79703
>> +          - rohm,bd79712
>> +          - rohm,bd79713
>>   then:
>>     required:
>>       - vfs-supply
> 
> [Severity: Low]
> Should this conditional also have an else branch that disallows
> vfs-supply?
> 
> Because vfs-supply is declared under top-level properties, dtbs_check
> still accepts it on rohm,bd79710 and rohm,bd79711 (as well as
> rohm,bd79700 and rohm,bd79701) even though those variants have no Vfs
> pin.  Adding an else branch with properties: vfs-supply: false would
> reject invalid nodes that specify it.
> 

This comment seems valid to me. It is not directly related to adding the 
support for bd7971x -family of DACs though. The comment is true even 
without this patch.

OTOH, the patch 1/4 is already an unrelated [to adding the bd7971x 
family] binding fix, so I will include also this fix if there is a need 
to respin. Else I'll send it as an independent fix.

Yours,
   -- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
