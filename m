Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741300;
	b=SeJPtVXxqFZ9iZHIJpV+E1W55wflP3VpBzn9iYV9Plny//UZFHeLZblQlCxZAdxnLPcb
	 fbwNNCLKU3AA4a8yIWob/+uc0f83a+FOHe84MLoGqAoSllj8djgt0QISlL64DIngAS/7g
	 54ubWvqpd5/zMYif88hliDAAnF12DHCut/yWDsMspijhlBS6Lb1vorAUGKHQNe3XTCetE
	 NVYJA8Tyg7E5JkVaSxfQAFpKAztVVtq++gvpElLUdsFPBQL0wGFHAKAq+L0pU3uVuKq8V
	 dAbalDRRGOyB+eeISrb1lgfScxMF5j4UDt+LOl6Ru5FSJiQYccLZz4RhZeXwmRkHM+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741300;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6DvU5WIMdAn2JDlXz3q05S8cwkQhBYirTMGkQGuOmPA=;
	b=5jph5WYO1UzNafhXJmZqa7E+35zQB/IrULjF3j1DObtbXBivWNgyCZsQt034xsDYFWzK
	 KbD5FscdfDb2rIc56nTjie/cqqO0BzTbdtHSpsD+C/pSVC30DsHVsOb1c8yLBHoA2NzEr
	 tLnnEoV/99ehMfPEAFqLWd0yiv5PwSOxj7VdF21w9KeZa0hTHwZgw3O38zH3h5GMNhdJH
	 j6Lsz67pUVTWQ3L9Pc5/xFGnEb9DmFtXniUfMGku+bU1EUG97aeV5SXy/qRa68Fi6T8mQ
	 Nd9mUYBISaqVHLwR6XcirO3POytj726b0yF8+W8bZ46WUJUhOmbNwAPoQLDnwp5jgtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CyVSK8X6;
	arc=none smtp.remote-ip=203.205.221.252
Received: from out203-205-221-252.mail.qq.com (out203-205-221-252.mail.qq.com [203.205.221.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE744606A31A;
	Sun, 20 Dec 2026 04:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE744606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CyVSK8X6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797741290; bh=6DvU5WIMdAn2JDlXz3q05S8cwkQhBYirTMGkQGuOmPA=;
	h=From:To:Cc:Subject:Date;
	b=CyVSK8X6uCBf7kuZpVqPFG9J2Tmr5jg4JBT6xiciBcRTasfaBn9Y2m3hwntRAVknz
	 cj+7WOX1mKz06+gsAvow8l75ZSMZr45nC6NuFMBW0D6Fgv3I6z0GSGjGEKWek0UFIV
	 gxqKH1+PzkLqoeI9E3dk+8bNb9Ha4l68+MgLT/Wc=
Received: from MYJGMC.localdomain ([180.165.34.178])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 86301079; Sun, 20 Dec 2026 12:33:35 +0800
X-QQ-mid: xmsmtpt1797741215tkrdn9h9r
Message-ID: <tencent_2A3B66752E70535FA76D5E25D2FE00B55509@qq.com>
X-QQ-XMAILINFO: McQ2ZMlMYdZ8uQOYZ7NDdw5vjj4qBFGY2PYzW1wHdDhMlUcQAI6RfhRQU0kTo4
	 edPlBHn6z+QlI/jik6zvR9cv/FqbIMOKGUbrT4jQ4nhD17byliG8P0GKBzXA1U9r1P7CT6aZXL4s
	 hPXO7ijr1r0B52D+eCYU/C/sX6zFVYYpeRwo9xjM1HK2N8w+Tt952qp2lj3QlHPECXvjOHg7aVKj
	 PPy87WcIvGPbSVCGEG+frFYJBAyx9B90ACKEXzUUHpRqc7iVvh/QMnJX7Ow0maK9rfwTS4Rvjh8p
	 ymjiclInO4Ujtrc8njVbRT9rhA/yEZTDMiNFGBB1cIZWAvvPgs7v6P0YsTYE/CsMYOqJIsxqg7v/
	 EeakK3fPhCN2cWnrco8aCjO5uqT1ERTBWl0G+cqpwA+m+arTKyeRKh2Tbub09H1c87KHLyLJCmAS
	 W/G/TkU9AQKij/VfqyzHM4UkUoo224Dd6nIY3X3JiT7N0HdtyqLPqsBHVmcCBKFSzNDIJlFyeTE8
	 fv7uZe+QqcVsjEXorLMzn6imbK38W6h06Pc6A6vixtYbypnmSPAZFdE+vFoBX3GSOdHE4j5ZsZZs
	 XPuVKXDHAc0vUFwh1LwNtgxcuBlQaBp0hPaq+pmrnMI0W5ZwZxdkb/dZhI815Ys5JNYalQbDqMJh
	 NGEueTI+a5W0JRdxLdisTUKsJ0vmDR010pNQ+9PgPcWOlHZJmzwZGXqrdR/N8eHpYLyFpynA2+Of
	 RbIhn2G2GD+VqXe2OAwMa5FH3mZjeDiiPBLIxQyCeK1AAxdz8WjrF/5jz2VZW7GiSdiKhnZCTBRQ
	 kts6hsqqn6WSyE8REShLjqN0BhHs/1MJNFFy6WusKCSNV8XWDFZecOOTgJ1robP1du1B1uWrOcUY
	 sgrHqPPg9Cw/uR6vNrNSJQnspy+fetI4ZDi1/3hvY+Q7Kni/jdxIMUD+pViWqx1UtsVpQeThsyAD
	 wQf5I8sfmklKF4M5u+uLB7KCxhrt8YK7/MWIidUqti7XCZDGjJgqEKrQ2HcW0Uc60RzYn5ZrHDQB
	 YQwRG+sOfkHgI48aWYj0nlXjLm7fSPVc6raDwSWWKujSKrRu3O
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-USESPAMBG: true
From: Pengji Li <wjjsn@qq.com>
To: linux-wireless@vger.kernel.org
Cc: Pengji Li <wjjsn@qq.com>,
	pkshih@realtek.com,
	johannes@sipsolutions.net,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: [PATCH wireless-next 0/3] wifi: rtw89: Support external calibration and board frequency limits
Date: Sun, 20 Dec 2026 12:31:50 +0800
X-OQ-MSGID: <20261220043304.208383-1-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

The TCL T20 Pro has two PCIe radios marked RTL8832AR and RTL8192XAR.
Both enumerate as 10ec:8852, but only the first has a 5 GHz RF path
and only the second has a 2.4 GHz RF path. The factory calibration is
stored in a separate flash volume rather than in the radios' eFuses.

This series documents the PCIe binding and applies the standard
ieee80211-freq-limit property to omit bands with no usable channels.
When the on-chip eFuse map is incomplete, rtw89 looks for an optional
map named after the PCI address. This follows the example of ath10k,
ath11k and ath12k, which use the bus type and device name to locate
per-radio calibration files. Userspace extracts each map before probe.
No board-specific file names are needed in DT.

An earlier OpenWrt version using file names supplied via DT was tested
on the T20 Pro with client association and DHCP on both bands. The new
PCI address lookup has not yet been tested on the board. The rtw89
directory was built on x86-64 with CONFIG_OF=y, CONFIG_RTW89_8852AE=y
and W=1. The binding and example passed dt_binding_check.

OpenCode assisted in adapting the OpenWrt patches, implementing
PCI address lookup, preparing the commit messages and cover letter,
and running the build and schema checks.

Regards,
Pengji Li 

Pengji Li (3):
  dt-bindings: net: wireless: Add Realtek RTL8852A PCIe devices
  wifi: rtw89: 8852a: Load an external eFuse map for PCIe devices
  wifi: rtw89: Honor device tree frequency limits

 .../net/wireless/realtek,rtl8852a-pci.yaml    | 47 +++++++++++++++++++
 drivers/net/wireless/realtek/rtw89/core.c     | 27 +++++++++++
 drivers/net/wireless/realtek/rtw89/rtw8852a.c | 39 +++++++++++++++
 3 files changed, 113 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/realtek,rtl8852a-pci.yaml


base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
-- 
2.56.1

