Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838039;
	b=tBk3YPrIie/6OdF2Go+ueWo+TrXRnbs+w/JzNheiqioqb2kyGrLAeUolG1HMqMgMg/w5
	 1ujA3pa1T0Uj8z5EbxFGxn6I4+QxZBiL1nANRgtwPqF/Wu5C+dNmv7khoxrzXTnYlejjA
	 rEeNJT7EAAHFIHZpEpWU+TiRhMQ71luvabzYslgIK3obDg82lEkC/qGB5jG4O2coDMTB+
	 rUVxTG3Z2QG0ZTpQ7/IiH8o9DK8v9pYC+bkK+JAna08MEk9V8xwsw9Y+JBp81PBzkS7k+
	 CUB7sKPNZZgwVqJrwhekFsn68kl9p8eMbR+WHChqCczrdt8CKNLjYZ+zmzhTwohqUnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
	b=wh4EyMjLKxnc+B25U7n4kXoIXE6cNjd3sbv6V8TRI9gNESJKFTjyLICjyBEhYeNBUCK1
	 V0dAHIlPkOmipvnWY4XJ7x7uyCDioqaIeEEcN5GbMOzcw+zRnoQ12o7fUDdjA5+5slxCA
	 6P6NCsIK6Q96wUffotDU6j7q9RyTjoVhhePMVy08I46U8w+4rZiOjiuNvUykFzMXmy3Ug
	 tZimzedHze/rUW9ejL3UNfNWsJqP016wHWDin1w28rWXEDPZCly7gWFpQqEV5XuB89XuV
	 GTvAC0vq7T/NUgX48C7q/JgjLFWrqfmvcSHy9QCWQ/u7LT3/tDQGOZ8lkuiKt0c0jKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YVo+wdtP;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5380606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5380606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YVo+wdtP
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6df5e315bd1so1093721eaf.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796838038; x=1797442838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
        b=YVo+wdtPxfS3MbhS2pbF0KpdIY46TpPzn/G7x+oDSI+YB8UiaKVMntf3BesUErSNfY
         Qxe8i+Z5so9ZIq/2Tow6P6I4kqraBp8l56jRR2SaqnhYLwNq95BFVtiGJ5vkvgn53wA0
         u4XeKs5+B6WhdLNXLi86VQvfODZ1aezEB2FchGzPzncrUPBS8hMg+badr0xG0FA7WknI
         UKoKErTls8Am6Ih+u9c3ArLd/0ZN7o4Y9ZAe4CShaWos3if2MI2e7+5jbUr+sKXE43Dg
         NPeS5deZmJC4iaSI0rAIqwwana0CD2LmSSsasigtpSf9IUKKayKpF6ZiWkoy7W6SY74W
         JR4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838038; x=1797442838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
        b=PIIrxIcR6cqhdgrzXwvKElaEZkaJZMqbiNCgZNSFy5KM0emaPBzVxCSVj1MfIGT2UG
         bIcunoRmsCnGDLXS8crLUS9c7CvFf3wFGwidbs8hjqDXLCmb0skJ/yF03tk9E3vLb9LP
         MMmuq1zB0PKD3c4wEqP8kq+eXVUvo8kIY0xQShW99GLrCDObUu4nbfgWQothywAByZiH
         RRv+YfnXd6W7vjBXwx5avtQeFcaZHhv7yqzuVFEvVGGjyTIEIhb5BgzJmd/AmLoyZLyr
         zYraRhcxfUZTmxwR69fjkK8BaKLv3hqTte7LguwbwWNKwDjPny3j8upUwKqbNOlLTQOa
         qrkg==
X-Forwarded-Encrypted: i=1; AL+hErH+l3ryZIN2KH/DchcroRkKBe7/5/pcf6SF8zinejy2xsk7epZXl98XHhE+8/CCueeiqR5hVZ9jSom2@vger.kernel.org
X-Gm-Message-State: APuU4Z9vdmMCiN5MhFyoehgC6+9OVBprWtUUWnOijEd2dMVWOR9LeWxk
	obx/FPWR6bgNt+cHOHtBJWUrGJ1arwsEMMXq8QTHUa3BOb0Ax0nAHrU6IsICHZ7fhTG73U55Yyf
	REr7pO4I=
X-Gm-Gg: AZFdTZcjIbE2CILpN3is/rZ0X5CuZyL6fbjy6G2V5WRMWAWerISVXyuwGCGe3+bwZEn
	m6VwGasB3o798BA4HQH5yUPmWXEa8rtskos43jNa8KirM/OYTgyZQpW7wCDxVPmobqZvbfIVIzI
	pvwu+yHjvcYYAMEp8OcVCddcKfwvOzGJlWClTak3H3pFrCfxemWuZ7EDGqW8QYxg0mS4tXRrrhr
	GpQO//bhJ8jyu3E0gnigi7Vamj8kNIrrPN+DzFOOeFQXT3oJfKz7BZnZ5lDSEKrpef+fGYGGP0A
	nOfeOKdLmwEAnvWOi9/gUxxX9oxvWQNuiXA1/+kj22jtHeqvHVma0BKrbDwtwXg5KWRGtgCwii6
	BgyJkPkMgpZvJVQ1WB78peeaBYr/LeOxXsBHxsqibEox+rtY20y1WpAy1ie0yojCjX6f4q0QP9I
	PAzTY5q3FS+eJcz29Grop7GaglJZwh812AT9B7PR2n7kNmbVlebF4IILYP5SfP92rmN638/BSQ0
	X/D64zDA6CwOmESm7KyBRyTu0HeMlXMhS8XAoHmGZaQlKod7NzEILo5eiYJActzHTnhZiLxcqyN
	3byhxUzhFCTkTX0r2Y8M1hL/bxW4+1Q=
X-Received: by 2002:a05:6820:7087:20b0:71a:f583:67e2 with SMTP id 006d021491bc7-71c299b7506mr1878149eaf.18.1796838037899;
        Wed, 09 Dec 2026 09:40:37 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2383534fac.12.2026.12.09.09.40.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:40:37 -0800 (PST)
Message-ID: <810a0313-3f93-406f-b4e2-8a34294e95d7@riscstar.com>
Date: Wed, 9 Dec 2026 11:40:36 -0600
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
Subject: Re: [PATCH v4 2/2] PCI: of: introduce
 of_pci_update_endpoint_node_ranges()
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, bhelgaas@google.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andrea della Porta <andrea.porta@suse.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
References: <20261209172420.GA1662172@bhelgaas>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209172420.GA1662172@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 11:24 AM, Bjorn Helgaas wrote:
>> But maybe that can be addressed whenever the need actually
>> presents itself?
> OK by me.

Great!

I'm working on sending one more update on this series (today).
The main things I'm revising is the descriptions, including
the subject lines (as you requested).  For now I am not
planning to revise the pci-ep-bus binding.

Thank you.

					-Alex
