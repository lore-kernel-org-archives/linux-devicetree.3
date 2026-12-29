Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565109;
	b=MsSZrTlttxmny8f44vLfvW0XT7RtNedFS1NmDqzyaIXv22u2AsZBM+Z4C8V/x4cdg+Vd
	 lghqLunIUSCvXhWd6x2XKGxSgw91LH7Vj9WZMu7XpvBzx5ddiNFwS1p7tzlIc5O4vn+lO
	 sUEk/4Ju2O0zZXbXQ1q/WcJ0+KbYxOa+9NrxSXhqfzVTFIoimQxr4cwKFUuDhe4hXXu9B
	 Kr7GrD6aQ0ZbzU86VtqZ22t/4n00yYuUljYrlUS3IwkgFcr+M4hLCgrXY0DFNdiO2S3Zh
	 PgKjUjHSJkkldcZGu3lSxmBwWMcHOcdTbI7GruA47K+kFhsgVVP1bUCCB7d4hK1YZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565109;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
	b=3KkR3eS7u7SKQ5zuu+f52bW0HPa/nzhlA5giuobRGeYzF+xJrOCxSCFzbZMlfrjh5zFK
	 z7j8oO0ZjkRf3LP7ojt6temmVVsRKp57d12lmh7N1SK+Ujn7vfgcfT7c1xEFW/iZmtTKo
	 J0gNclc+dlBO8Kt24oExcoHNNl2OgC3MRg1Do0c2dafGXsMOJR3K6aag3hP8yM5A81wgX
	 SaHkxuDV6F2ZDMHTpZ7bYkRDc5ZQyXbQqKwe+UwO78KlQTajM/tIujO1T9CIXpJcfySmi
	 1rjlnmT3PSJ7/4/5eJ5LqAcWqfB/5dh+nSy2lD/zWu7kmz14qet83r7Os3EQS55mNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CnHcb3gm;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8778B606A689
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8778B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CnHcb3gm
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so5673972a12.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:25:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565109; x=1799169909;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=dsSK3mwJLOIgSXFdhK/Pqkrt9AEe0MLkaCVQp1nXQZL0sXuYaXCRnSX5nuKt7V/Vcd
         ekEKsPBnyoMv0j3Z6jB1bORCiyvH6czs/QHFFOQDrq0uChZffQ9syZCdykDEkYLDw91R
         LLAky9whdGpy6wQb9paHA//mGJQYPPpSnUQjdf5HD3VfnkqQHQF1ojdDa/FzvV3jDcHW
         Wusem8CKVMPAHsgH90C7PhAlWncMvg4zf/JXeoZquZjcHGG2xiMcReVnKGWRYVmbsaa/
         r8R2+r/Zu3BWNXnio+BJCiFwosIu/N0aKCqGZguG8Mg2pjvUYoaNTg0kEQDtyLYvc5dL
         TC1A==
X-Forwarded-Encrypted: i=1; AL+hErFWLJzM9fXKjH6tppP1JSjoUn9bxQQ70ZiuGYza3DCU0Dmr9y2as0Xrd9yczxx5pBHFWLAHVcPNpRyp@vger.kernel.org
X-Gm-Message-State: AB4q+uEgdMfeVh7RIg0NAEL53jYmatUk8I9y0NU84lJrl1USjrGI7IaD
	df2AWG5a/75CQATNe+hjdwxUJkxUy9nW6JzQ2f+wmXbCum19UOkOobCIwfO4c7VZmlrJXx2hKY/
	V/O1G6he7KBwnBbETwEicXXNfVUtea1Z8IyFYmwCdCuaRmOZQwmpDo9QlUuAy+zp6SmeHRD6JoJ
	ctMVCeVtft/v2zoZCAO+KfNZ0z4r+BccOt+pyNdPTwh9frGqWcJTjgLSAeu/Kk6RQ1IXNtN372Z
	zWpOBpVnazG7IkixzLtqA==
X-Gm-Gg: AZFdTZdzp2a7hNKx6qD1ubUOvQsdJqF/o8lqHpH/li8bOYOZI47QMz6+sBbaBmDeS3o
	qMy2qRA6xk1vH4MrVsFVo7OZ5kctAUDbWts7GUDB/rT6mJYAszM5btYj6LSfcJEz6ltMZq1Bp30
	hFgf4HpMukqP+5lg3QtRadAevrRV5kyeX4LXwQquEWptXrpwX2A2rvl7rmHbGClzL37ePBaZj6O
	/4RZRk20orfnKeLJyJU3Sf1XLg19N6qNkt/vl9RBiYRbMiFuflI86obA4lImvnbPKBtQBb+Jb5u
	VpWr7vPrUU2TCI+hNb7XSe1XGA7a5dxoFbBk8kV85yNdwGoEK023MsG2crkOv667hd9PbxREJz2
	I3n7TwFQNUocPkbiYyrXlfuoNLGMuNfE2k7p5Im3KDrdDTSAflGTlzLB/PETW2UsZAgIYhQWRaj
	9LYEgv3IQepcBAFedhjSKYl4PQSiiOAJ06cz6hG6rmEUybhAb8No4=
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr20648968a91.45.1798565108779;
        Tue, 29 Dec 2026 09:25:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc257c2021sm12015577a91.5.2026.12.29.09.25.08
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9171463eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565107; x=1799169907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=CnHcb3gmyb4en3FzexK47km+Ff2r8pBP+4qcTx1FBrnUxSDDtPoE0Z+RzFiLEwfBpw
         aX6h6j4bzX9I2c/i5UZ7cmCzAi6Yo2oNDUWWlycc+SyFTfNvmtNhEF+JRSF2ZqXqxMWm
         7MVQcO+AhN/14/0ZLE2rSYdgbvuSiSn1EUGTU=
X-Forwarded-Encrypted: i=1; AL+hErEA/tgcibbWMAtam8pLE7z2fL4gpBVe0O0WJHDB5KvK6TSdvqLH9LG+W61C+EBrrCnMKyVoLOQdJVVT@vger.kernel.org
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424199eec.0.1798565107098;
        Tue, 29 Dec 2026 09:25:07 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424125eec.0.1798565106245;
        Tue, 29 Dec 2026 09:25:06 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92978281c88.6.2026.12.29.09.25.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:05 -0800 (PST)
Message-ID: <fe714228-1686-446a-bc10-220665b1bfbe@broadcom.com>
Date: Tue, 29 Dec 2026 09:25:02 -0800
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
Subject: Re: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-3-hjf3108@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261224073316.285601-3-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 keyhole interface to the Power Management
> Bus as the BCM6846.
> 
> Move the cells to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

