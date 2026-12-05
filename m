Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468391;
	b=Xw5Gar5i1ARqyjil+m323ldclRP+PRODm2FwvcljNodPrdXOQb7caJgfvhTEcNA2fdUh
	 2IvOoaweDfP1f5SETlu9CkpoO6tvFeJkVYLeQMIMaQtnZu9q7qo2G1NDsh3ObVGMewVY+
	 xEA3img0QvEcgOaOQMRAuLus40P19ECcwx/ilN2yeAnoEfXhIJ3h0Qqj8Emjcmonx+jg2
	 soktcP3gyv25cjENODqo+fehtpM8vzN1WbosQthHF5/T7VKS1F1Fzg6IVC69ugpACTHRp
	 nacVQlAh8Fi6+y9eDOqVo1/Nvz935Nuve4uVfPdr+MKFFaF5eL3uxIWOoc5P2R6xDBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T+FmTJpu065OhnLLT09JQgO9VrZDe1M553HSRu6lWYU=;
	b=h3YMCo+qTvB63K5qc83pH7wZyNOR/5NcEzK0CsibN166fmF77C9gzC/b2aupNshx4DaW
	 RcqXx98XN5YAYlYcN0OjlhApwsUzLyMXIHSUC0mx90FG4MSNcZAdXC405kWA9kdJz7ogC
	 BCCnjhvSKuKPcKYTeQGPkRpvPM/xPdhqeCL7GH6tfgJc6znBVZM7BEWo61Igq/Ni/Iulv
	 93z2LDox08QvY9mqt6E1M/yzJ2UvmeluEeN3wiC1Lk9gRstVWD8Ttt61pcupoz5ajHhNS
	 s0RZhO2dtcX8enI/DQ7LIdkQMlwJaPyPtgjmZ2qxa/x6M46Pd7zkOk9r2e8kkd6MsEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxijuSTY;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE695606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 10:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE695606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxijuSTY
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c52760864dbso152864066b.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 02:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468389; x=1797073189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+FmTJpu065OhnLLT09JQgO9VrZDe1M553HSRu6lWYU=;
        b=TxijuSTYP7vxNm+bKUKtRHxvskuJOsJaaKsYRuh59XcJaw/AMF1Vrg0gYkST6RQ8gC
         S3gSAUtGKpuNVSKvboAzzAoPfIGsxeRfh20bp/Vjbdz1WBcS600IdKWgizYzmD5uJSqg
         nV6abt2MLdr0zpCa4RTQoOkzeL0YwmV7/W0KUOMWI91+ZZdAiE7z0ypEWqgnp49WaPst
         sEYd827Q2GIXIifKd03/dEdqxgACHysioQ/pVaqjWM4r6YW2TveGrms1FVCEB9k2iRNo
         jdrUXz6YKwjaOiHfYR7fXuM/yr1nQ0qknqzy7sJH0Z66aWr5YS7BMiA79SBJ9ghqnCim
         Q93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468389; x=1797073189;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T+FmTJpu065OhnLLT09JQgO9VrZDe1M553HSRu6lWYU=;
        b=qPMJSwp+yIih0b8YOYoFC76X3VUYRZ5AAvwaJ4vZZXj3R2qOH8M9SFDpzluYGqZTR6
         yPYEjPDK/NkIqhJU+YN6zAQcwNyycRGC7uVbxlB23zkZlksp629wlH7Lr4JN+yldSLIw
         KwF9+VrcEibos1avAlt6afE7MAm9vi+h8rNrASh5r6VRhmLiiyDRpaFIPvIh2HAam5Oq
         5tRpA75gGzeO5MKvQJZWh+1O38KGlz3F5CV1jUqU65zce/S5fIpQEcZ1Yk1/jW+FD9z7
         39ZRB+EASzSPneXrQe1EKrIf5IYCFTPDCsbDZFLnsnaaOZw+RPgdhqsXWK3PLHBXTYaq
         BYeg==
X-Gm-Message-State: APuU4Z/OpV4W4GWRKMRpPnj4WIlPfk6GZDrA3m71DhyUL7P5vHg69kVP
	PPpgtk3kH6pEEvXVMlpx0GDYGokk5o1SgixTmgY2bGQw+2iJqbp3AWxT
X-Gm-Gg: AZFdTZeNhPE5GWem4GNWMLSyhd0/XV4Rhy+P1Qt5H+kMnsvn+hWQoV03pAZct6VHvLf
	J/lxW4bv4jPrMYhRzOdgqX1QZWdPtoycX4hgadtF79qioPZuTdraZ+1aZ9i+uiymbn5gfPJSDHC
	MXfph0SfMJEB1D8Kjxtboh2ZJauQU0mYrLO/Z6GyEldC+eM1KiY89CKPPY9BVbfXBvbJjm2obJ3
	FiumSXB0NFbib9P3jysJE7AwpU6oWToeuQPxS8eXfuTlFk+d4+bX73YH58rNYAoEPGaW81JuiXI
	nFrwq7RspWCaGxmCo1Qy2vz3ECzyJcBtgPrhNXhzlxvNEarw3/EC/hvJN0a7PIdd8PRCGNQvR6y
	frXRuwzwDU4LmsfmqYhptm5rlNg0TDzjgvKcOYZSYbMenygLULrsgDTKanb6xMtvMqjPU7jzTuF
	YoUnz/xfjNkJBih+JKA9VpZMbaR/VyllTJ13fGmHjJuPN6hJtzd3TvSP4QYR4xN11quXafLK1Ix
	r+3H1GXeTLaUYYwuPhGDqZJF6wWXGekpegczu98rXaEvgw7EPeaZ4oa1zIR9hv6OsdbV7AaEwnJ
	uH6AsN60mSwnCqs9EtwcdqRcRPa7TUUcwQj/o48A7ZNUCOR5kb0=
X-Received: by 2002:a17:907:7294:b0:c50:750a:6a1b with SMTP id a640c23a62f3a-c526223e76fmr347674166b.29.1796468389166;
        Sat, 05 Dec 2026 02:59:49 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fcf5sm233987766b.29.2026.12.05.02.59.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 02:59:48 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <4a394f1c-8b74-4672-8e0a-cf366e6640a2@gmail.com>
Date: Sat, 5 Dec 2026 12:59:48 +0200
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
Subject: Re: [PATCH v3] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: sashiko-reviews@lists.linux.dev, Erikas Bitovtas <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
 <sashiko-outbox-249399@kernel.org>
Content-Language: en-US
From: Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <sashiko-outbox-249399@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> [Severity: Low]
> Should gpi_dma1 and qupv3_id_1 stay disabled until a peripheral under them
> is enabled?
> 
> In sc7180.dtsi, i2c4 is a child of qupv3_id_0 and references only gpi_dma0,
> while every child serial engine under qupv3_id_1 remains disabled.  Enabling
> both unused controllers probes them and registers unused DMA channels with
> the default dma-channel-mask.
> 
I've seen some device trees where I2C controllers are enabled but no
devices are enabled due to missing drivers, like so:

&i2c0 {
	status = "okay";

	/* Samsung S3NRN4V NFC@0x27 */
};

Should I do the same?

Respectfully,
Erikas Bitovtas
