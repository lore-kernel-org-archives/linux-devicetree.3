Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663086;
	b=kmocWuNAd4EH/ZzOCAMy7gTQbqX9YiKlzDWtb0LYD/vaGB05aIIPSYKg7o8+ezHIVO1H
	 vP04y8t5BEvgnBkGvIKs4Ck8T7uEWbqoypaHAKusM/beYz3pUhQOgOYIOspkx14nLMSyr
	 89wsmVBfK2PTudjWGjsQ9G5Exn4IO/QkaK6feE9K5wSNX5GcQW7bkGE4EMH8Oz7tHBdk0
	 0+Nzcw+ZpKmFaY/Jqxfq6yI+nfSnVKFjEaa9KkEPAwtKsDgjeRbFQfo1pxbSKHfJNtKhi
	 AEq5xwk4iC38dpZWcRRm40NWG5oY1vtI58b40HtAJTtsZb2M3l2i4n+BUJjlw8Lo6wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663086;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:Date:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QyvkxIpBVhbaC0ghmdS4jobvkZOBD/2PNe4WprfuizE=;
	b=W8wORsv7pU7NDTRlt+KIBM7matFasIeYPvE1BoYHuGjieEPoJgFOAEwXKMaU91CmgXoy
	 uHkLW1W2FQBneSRnqPxnhQ7subAlZwTtZCnLfd+rYtNP9TSoD6jQyHf2J1lbzVKZh7Y66
	 WVwCMF6kf7oGA3DhMOkYqeHtEVEqvMDFEyqVi6W0Ol0WrqXvBDfFCpsOwbBK92GjPJVzM
	 ypxk3AoIX68nFJIacODNGzPUBdLc4mWHKSvglWQuKAkM5RAxoqyjnNrhW3TyxkWlnfd/u
	 7V+0wJV+87fOLlKZqJcVMl7FdeEe/ylsWc5jKHowRL8fENPckMHYMwDEXS6ovsO5J3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=WyEWCCwW;
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F32B606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F32B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=WyEWCCwW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798663082;
	bh=QyvkxIpBVhbaC0ghmdS4jobvkZOBD/2PNe4WprfuizE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WyEWCCwWkX1okFuTWZ7XCYg69iIHdMVbRvWTXp58Wbrr3fAb0LIggsGxUr9xw8455
	 W793qtFA2VfBcIua8LVpXEjCa2cN079ZbaNcDy+vb0oCso4dcLahYjk2TnRWHQ5VMV
	 Qn96szYdMGiQeKri76vLJvFJZ4RujM5lK4i+sg3I=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 97B88C1A; Thu, 31 Dec 2026 04:37:59 +0800
X-QQ-mid: xmsmtpt1798663079the48vo5p
Message-ID: <tencent_4EA933621ED3852D8B54ECFB4843B80AD605@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+VfVO4Tym1LafWKf/0Hid7O3OPedh9cLXsLbOgl5KijVdGR59kL
	 fgmU0cNBCGUSQbIQEl2Oj+yo5iAyl5u0Wati4e+F0eGyNH/xi5uPPbZTPMZgZWG+s85v75vBD4XP
	 +inIMzfVtY/ijC1EIPFn3MxNqOCAon8YGWkB/OChFWqtQLP9w/dGc49Ci+6It7nf5zY2yVmtXESh
	 uhKJOpUbu3N+sJxCPLj1GROHIAue3UHrzAnX62kJ/ReZ2O0bvNzq/333WdSRv11g/0VTFp521qyM
	 ITnirKZoK1OeKeuUk/80BzVHAIET6AJENKIabFXKRt667blXIJDDi4YXz3SvetU+zRbipVWft0K6
	 eaMUc+N12JVg/jDyvgxzFoUizEZHxa2Syzy9Mn0BOw//FeMsyqCkgla7C9kpvud8Tgm48iVYSXqX
	 rKTBhliNzuL2zTsEImdG7Wj8Hr+j94NhUJnRgvBtClDeOzydMeq9uas+djs368JkpBxn7Xhnm+EH
	 kqqqBj57RKJ4REDWV5mFewVG2OhLbUIk0hiV/ziQJzcGqZ4pgNI6o/TREwvHT1eZXYlMRZGgsMzg
	 ADAHmWeFR0opetPwQUvbFIHZFEKsxN/o37vvg3XoZiAgkBQkDKk7kCKwzy6+nPgmQKDsVofrdJrs
	 eTET5rjRulFZtf/g7YNxt5k2wyR2mX3h6kK9q++KhsPLS+NhnwtgFdGjg2UGEKLP104bICV8WxM0
	 hqv4v74r4bPG4ZGX2TiQ+7PrChfxK5qT5I+6VQoUM4WzrCPEzojWZXh7QjCTJ0qED3EEPARoXIFI
	 yPFOwyU2JR6yBkj+N2TC96+I1yFCFMQY6i9ZhkpUl5FKZU0JZZ2FrJ9dchQFg58wkk41okF+OSQw
	 Zz5AGw6LhMDtUNLt6vY089m8A1P0Rxm2+B/q8hBhf43kOPat08hIw2YYP91pdZUeHnA13VoeiRV2
	 R5+SIrjSKqVga8Lmmq6Umdo2wOrFVw1Jvpgrzk1axqa7X1efGI892biSBRi1NrB5v8bj/DuRdwhb
	 aHyLFJ7VCc4hbZl89ZHpcnUbOS/hK+HQS3ostc/xNojTXWIg2r3ZgDs7bMrwwUfN4bPOkgAvTiwP
	 CGGmKtCBPJGHJOlfAiKsQFMgP27sSUWT/Pu7Yq
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
Sender: pnut@vip.qq.com
Date: Thu, 31 Dec 2026 04:37:59 +0800
X-OQ-MSGID: <f9acf70b9f626a5aa75eed72d19d3c63@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Yan <andyshrk@163.com>,
 devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v3 4/5] arm64: dts: rockchip: Enable USB-C sink role on Cool Pi CM5 GenBook
In-Reply-To: <tencent_CE727716CC93B94C65F98B991DB90A1BC00A@qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
 <20261226-b4-coolpi-genbook-dts-v3-4-b3988bb49215@vip.qq.com>
 <sashiko-outbox-288658@kernel.org>
 <tencent_CE727716CC93B94C65F98B991DB90A1BC00A@qq.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi Krzysztof, Heiko,

Quick correction on my previous reply regarding pd-revision for
patch 4/5: I borrowed the 01 02 version bytes in that earlier proposal
from a board with a different controller.

Page 12 of the Hynetek HUSB311 datasheet, Rev. 2.2 [1], lists these
read-only defaults for USBPD_REV_VER:

  0x08  USBPD_VER  0x11   Version 1.1
  0x09  USBPD_REV  0x20   Revision 2.0

In the binding's byte order that gives:

  pd-revision = /bits/ 8 <0x02 0x00 0x01 0x01>;

The GenBook V20 schematic lists HUSB311/FUSB302BMPX at U41. I have not
verified the fitted part against the production BOM or read those
registers directly on this board, so the datasheet defaults alone
cannot confirm the compliance level of the assembled port.

There is also a separate display bug in tcpm.c (minor is placed in the
low nibble while the Type-C/PD class code displays the high nibble), so
a local sysfs version of 1.0 cannot settle this either.

Would you prefer 02 00 01 01 based on the documented HUSB311 defaults,
or 02 00 00 00 to leave the version unspecified pending board-vendor
confirmation? I will wait for your guidance before preparing v4.

[1] https://www.hynetek.com/uploadfiles/site/219/news/d40a93a7-ce16-42d4-bee6-8e782a1fb480.pdf#page=12

Thanks,
Ruiqi

